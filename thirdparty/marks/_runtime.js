// Shared page runtime for the Nelson d3 toolbox.
// Authored JavaScript, inlined offline into every rendered page. It defines the
// helpers that the per-family render templates use through the `nelson` object,
// plus _draw (build the svg and run a render template) and the SVG/PNG export.
// All helpers follow the D3 idiom: the margin convention, scales, axes, data
// joins. The user never writes any of this; the factories do.

// Accessor builder: a field name, a column index, or a function.
function _acc(spec) {
  if (typeof spec === "function") { return spec; }
  if (typeof spec === "number") { return function (d) { return d[spec]; }; }
  if (typeof spec === "string") { return function (d) { return d[spec]; }; }
  return function (d) { return d; };
}

// Margin convention. config.margin is [top,right,bottom,left], or an object, or
// a scalar applied to every side; otherwise sensible defaults.
function _margin(config) {
  var m = { top: 40, right: 24, bottom: 44, left: 56 };
  var v = config && config.margin;
  if (v == null) { return m; }
  if (typeof v === "number") { return { top: v, right: v, bottom: v, left: v }; }
  if (Array.isArray(v)) {
    return { top: +v[0], right: +v[1], bottom: +v[2], left: +v[3] };
  }
  return {
    top: v.top == null ? m.top : +v.top,
    right: v.right == null ? m.right : +v.right,
    bottom: v.bottom == null ? m.bottom : +v.bottom,
    left: v.left == null ? m.left : +v.left
  };
}

// Cartesian frame: inner <g> translated by the margins, plus the title.
function _frame(svg, config) {
  var W = +config.width || 640;
  var H = +config.height || 400;
  var m = _margin(config);
  var innerW = Math.max(0, W - m.left - m.right);
  var innerH = Math.max(0, H - m.top - m.bottom);
  var g = svg.append("g").attr("transform", "translate(" + m.left + "," + m.top + ")");
  if (config.title) {
    svg.append("text")
      .attr("x", W / 2).attr("y", Math.max(16, m.top * 0.55))
      .attr("text-anchor", "middle").attr("font-size", 16)
      .attr("font-weight", 600).attr("fill", "currentColor")
      .text(config.title);
  }
  return { svg: svg, g: g, W: W, H: H, innerW: innerW, innerH: innerH, margin: m };
}

// Standard bottom x-axis and left y-axis, optional grid and axis labels.
function _axes(ctx, x, y, config) {
  var g = ctx.g, innerW = ctx.innerW, innerH = ctx.innerH;
  var grid = config.grid !== false;
  var xa = d3.axisBottom(x);
  var ya = d3.axisLeft(y);
  if (typeof x.bandwidth !== "function") { xa.ticks(Math.max(2, Math.round(innerW / 80))); }
  ya.ticks(Math.max(2, Math.round(innerH / 50)));
  if (grid) {
    g.append("g").attr("class", "grid").attr("transform", "translate(0," + innerH + ")")
      .call(d3.axisBottom(x).tickSize(-innerH).tickFormat(""))
      .call(function (s) { s.select(".domain").remove(); s.selectAll("line").attr("stroke", "currentColor").attr("stroke-opacity", 0.12); });
    g.append("g").attr("class", "grid")
      .call(d3.axisLeft(y).tickSize(-innerW).tickFormat(""))
      .call(function (s) { s.select(".domain").remove(); s.selectAll("line").attr("stroke", "currentColor").attr("stroke-opacity", 0.12); });
  }
  g.append("g").attr("class", "x axis").attr("transform", "translate(0," + innerH + ")")
    .attr("fill", "currentColor").call(xa);
  g.append("g").attr("class", "y axis").attr("fill", "currentColor").call(ya);
  g.selectAll(".axis text").attr("fill", "currentColor").attr("font-size", 11);
  g.selectAll(".axis path, .axis line").attr("stroke", "currentColor").attr("stroke-opacity", 0.5);
  if (config.xlabel) {
    g.append("text").attr("x", innerW / 2).attr("y", innerH + ctx.margin.bottom - 6)
      .attr("text-anchor", "middle").attr("fill", "currentColor").attr("font-size", 12)
      .text(config.xlabel);
  }
  if (config.ylabel) {
    g.append("text").attr("transform", "rotate(-90)")
      .attr("x", -innerH / 2).attr("y", -ctx.margin.left + 14)
      .attr("text-anchor", "middle").attr("fill", "currentColor").attr("font-size", 12)
      .text(config.ylabel);
  }
}

// Ordinal color scale from config.colors (an array of hex) over a domain.
function _colorScale(config, domain) {
  var colors = (config && config.colors) || ["#5470c6", "#91cc75", "#fac858",
    "#ee6666", "#73c0de", "#3ba272", "#fc8452", "#9a60b4", "#ea7ccc"];
  return d3.scaleOrdinal().domain(domain).range(colors);
}

// A single shared tooltip bubble.
function _tip() {
  var el = document.querySelector(".d3-tip");
  if (!el) {
    el = document.createElement("div");
    el.className = "d3-tip";
    document.body.appendChild(el);
  }
  return {
    show: function (ev, html) {
      el.innerHTML = html;
      el.style.opacity = 1;
      el.style.left = (ev.clientX + 12) + "px";
      el.style.top = (ev.clientY + 12) + "px";
    },
    hide: function () { el.style.opacity = 0; }
  };
}

// Draw a simple categorical legend at the top-right of the frame. When
// config.legendToggle is on, clicking an entry hides/shows the series whose
// marks carry [data-series="i"], and the entry dims.
function _legend(ctx, names, color, config) {
  var g = ctx.g.append("g").attr("class", "legend");
  var item = g.selectAll("g").data(names).join("g")
    .attr("transform", function (d, i) { return "translate(0," + (i * 18) + ")"; });
  item.append("rect").attr("width", 12).attr("height", 12).attr("rx", 2)
    .attr("fill", function (d) { return color(d); });
  item.append("text").attr("x", 16).attr("y", 10).attr("fill", "currentColor")
    .attr("font-size", 11).text(function (d) { return d; });
  var w = 0;
  item.each(function () { w = Math.max(w, this.getBBox().width); });
  g.attr("transform", "translate(" + (ctx.innerW - w) + ",0)");
  if (config && config.legendToggle) {
    var hidden = {};
    item.style("cursor", "pointer").on("click", function (ev, d) {
      var i = names.indexOf(d);
      hidden[i] = !hidden[i];
      ctx.g.selectAll('[data-series="' + i + '"]').style("display", hidden[i] ? "none" : null);
      d3.select(this).attr("opacity", hidden[i] ? 0.35 : 1);
    });
  }
  return g;
}

// Optional zoom/pan and brush selection on a cartesian chart, opt-in through
// config. Zoom pans and scales the whole plot group; brushX reports the selected
// x range back to Nelson (nelson.emit "brush"). x is the chart x-scale.
function _interact(ctx, config, host, x) {
  var ml = ctx.margin.left, mt = ctx.margin.top;
  if (config.zoom) {
    var se = config.zoomExtent || [1, 8];
    ctx.svg.call(d3.zoom().scaleExtent(se).on("zoom", function (ev) {
      ctx.g.attr("transform", "translate(" + ml + "," + mt + ") " + ev.transform);
    }));
  } else if (config.brush && x) {
    var bg = ctx.svg.append("g").attr("class", "brush");
    bg.call(d3.brushX().extent([[ml, mt], [ml + ctx.innerW, mt + ctx.innerH]]).on("end", function (ev) {
      if (!ev.selection) { if (host && host.emit) { host.emit("brush", { x0: null, x1: null }); } return; }
      var a = ev.selection[0] - ml, b = ev.selection[1] - ml;
      var x0 = x.invert ? x.invert(a) : a, x1 = x.invert ? x.invert(b) : b;
      if (host && host.emit) { host.emit("brush", { x0: x0, x1: x1 }); }
    }));
  }
}

// Entry animation duration in ms (0 when animation is off). Set by the chart
// animate() method, read by the templates that support an entry transition.
function _dur(config) {
  if (!config || !config.animate) { return 0; }
  var d = +config.animateDuration;
  return isFinite(d) && d > 0 ? d : 800;
}

// Build the nelson helper object handed to every render template.
function _mkNelson(host, config) {
  return {
    emit: function (name, payload) { if (host && host.emit) { host.emit(name, payload); } },
    acc: _acc,
    margin: _margin,
    frame: _frame,
    axes: _axes,
    colorScale: _colorScale,
    tip: _tip,
    legend: function (ctx, names, color) { return _legend(ctx, names, color, config); },
    interact: function (ctx, x) { return _interact(ctx, config, host, x); },
    dur: _dur,
    animated: function (c) { return !!(c && c.animate); }
  };
}

// Create the svg (responsive viewBox) and run the render template.
function _draw(wrap, payload, host) {
  wrap.selectAll("*").remove();
  var config = payload.config || {};
  var W = +config.width || 640;
  var H = +config.height || 400;
  var svg = wrap.append("svg")
    .attr("viewBox", "0 0 " + W + " " + H)
    .attr("preserveAspectRatio", "xMidYMid meet")
    .attr("width", "100%").attr("height", "100%")
    .attr("font-family", "sans-serif");
  var render = payload.render;
  if (typeof render === "function") {
    try { render(svg, payload.data, config, d3, _mkNelson(host, config)); }
    catch (e) { console.error(e); }
  }
  return svg;
}

function _svgString(svg) {
  if (!svg) { return ""; }
  var node = svg.node();
  node.setAttribute("xmlns", "http://www.w3.org/2000/svg");
  node.setAttribute("xmlns:xlink", "http://www.w3.org/1999/xlink");
  return new XMLSerializer().serializeToString(node);
}

// A standalone, display-ready SVG string: a clone sized from the viewBox, with a
// white background and currentColor resolved, so it opens correctly as a file
// without disturbing the live chart.
function _svgExport(svg, background) {
  if (!svg) { return ""; }
  var node = svg.node().cloneNode(true);
  var vb = (node.getAttribute("viewBox") || "0 0 640 400").split(/\s+/);
  var W = +vb[2], H = +vb[3];
  node.setAttribute("xmlns", "http://www.w3.org/2000/svg");
  node.setAttribute("xmlns:xlink", "http://www.w3.org/1999/xlink");
  node.setAttribute("width", W);
  node.setAttribute("height", H);
  node.setAttribute("color", background === "#1e1e1e" ? "#e6e6e6" : "#333333");
  var bg = document.createElementNS("http://www.w3.org/2000/svg", "rect");
  bg.setAttribute("x", 0); bg.setAttribute("y", 0);
  bg.setAttribute("width", W); bg.setAttribute("height", H);
  bg.setAttribute("fill", background || "#ffffff");
  node.insertBefore(bg, node.firstChild);
  return new XMLSerializer().serializeToString(node);
}

function _pngDataUrl(svg, scale, background, cb) {
  if (!svg) { cb(""); return; }
  var node = svg.node();
  var vb = (node.getAttribute("viewBox") || "0 0 640 400").split(/\s+/);
  var W = +vb[2], H = +vb[3];
  var ratio = scale || 2;
  var s = _svgString(svg);
  var img = new Image();
  img.onload = function () {
    var canvas = document.createElement("canvas");
    canvas.width = W * ratio; canvas.height = H * ratio;
    var ctx = canvas.getContext("2d");
    if (background) { ctx.fillStyle = background; ctx.fillRect(0, 0, canvas.width, canvas.height); }
    ctx.drawImage(img, 0, 0, canvas.width, canvas.height);
    cb(canvas.toDataURL("image/png"));
  };
  img.onerror = function () { cb(""); };
  img.src = "data:image/svg+xml;charset=utf-8," + encodeURIComponent(s);
}

function _downloadSvg(svg, name) {
  var s = _svgString(svg);
  if (!s) { return; }
  var b = new Blob([s], { type: "image/svg+xml" });
  var a = document.createElement("a");
  a.href = URL.createObjectURL(b); a.download = name || "chart.svg"; a.click();
}

function _downloadPng(svg, name) {
  _pngDataUrl(svg, 2, "#ffffff", function (url) {
    if (!url) { return; }
    var a = document.createElement("a");
    a.href = url; a.download = name || "chart.png"; a.click();
  });
}
