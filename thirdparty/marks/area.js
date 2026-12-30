// Area chart render template for the Nelson d3 toolbox.
// data = { x: [...], series: [ { name, y: [...] }, ... ] }. Several series stack.
(svg, data, config, d3, nelson) => {
  const ctx = nelson.frame(svg, config);
  const X = data.x || [];
  const series = data.series || [];
  const names = series.map((s, i) => (config.names && config.names[i]) || s.name);
  const rows = X.map((xi, i) => {
    const o = { _i: i };
    series.forEach((s, si) => { o[names[si]] = +s.y[i]; });
    return o;
  });
  const stack = d3.stack().keys(names);
  const layers = stack(rows);
  const x = d3.scaleLinear().domain(config.xDomain || d3.extent(X)).range([0, ctx.innerW]);
  const top = d3.max(layers[layers.length - 1], d => d[1]) || 0;
  const y = d3.scaleLinear().domain(config.yDomain || [0, top]).nice().range([ctx.innerH, 0]);
  nelson.axes(ctx, x, y, config);
  const color = nelson.colorScale(config, names);
  const area = d3.area().x((d, i) => x(X[i])).y0(d => y(d[0])).y1(d => y(d[1]))
    .curve(d3.curveMonotoneX);
  const tip = nelson.tip();
  const dur = nelson.dur(config);
  let clipId = null;
  if (dur > 0) {
    clipId = "d3clip" + Math.floor(Math.random() * 1e9);
    const rect = ctx.g.append("clipPath").attr("id", clipId).append("rect")
      .attr("x", 0).attr("y", 0).attr("height", ctx.innerH).attr("width", 0);
    rect.transition().duration(dur).ease(d3.easeCubicInOut).attr("width", ctx.innerW);
  }
  const layerSel = ctx.g.selectAll("path.layer").data(layers).join("path").attr("class", "layer")
    .attr("data-series", (d, i) => i)
    .attr("fill", (d, i) => config.color || color(names[i]))
    .attr("opacity", series.length > 1 ? 0.85 : 1)
    .attr("stroke", "none").attr("d", area)
    .on("mousemove", (ev, d) => tip.show(ev, d.key))
    .on("mouseleave", () => tip.hide());
  if (clipId) { layerSel.attr("clip-path", "url(#" + clipId + ")"); }
  if (series.length > 1 && config.legend !== false) {
    nelson.legend(ctx, names, color);
  }
  nelson.interact(ctx, x);
}
