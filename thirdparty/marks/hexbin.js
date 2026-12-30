// hexbin render template for the Nelson d3 toolbox.
(svg, data, config, d3, nelson) => {
  const ctx = nelson.frame(svg, config);
  const X = data.x, Y = data.y;
  const x = d3.scaleLinear().domain(d3.extent(X)).nice().range([0, ctx.innerW]);
  const y = d3.scaleLinear().domain(d3.extent(Y)).nice().range([ctx.innerH, 0]);
  nelson.axes(ctx, x, y, config);
  if (typeof d3.hexbin !== "function") { ctx.g.append("text").attr("fill", "currentColor").text("d3-hexbin add-on not loaded."); return; }
  const hb = d3.hexbin().x(d => x(d[0])).y(d => y(d[1])).radius(config.radius || 14).extent([[0, 0], [ctx.innerW, ctx.innerH]]);
  const pts = X.map((xi, i) => [xi, Y[i]]);
  const bins = hb(pts);
  const color = d3.scaleSequential(d3.interpolateYlGnBu).domain([0, d3.max(bins, b => b.length) || 1]);
  const tip = nelson.tip();
  ctx.g.append("g").selectAll("path").data(bins).join("path").attr("d", hb.hexagon())
    .attr("transform", d => "translate(" + d.x + "," + d.y + ")").attr("fill", d => color(d.length))
    .attr("stroke", "#fff").attr("stroke-width", 0.3)
    .on("mousemove", (ev, d) => tip.show(ev, d.length + " pts")).on("mouseleave", () => tip.hide());
}
