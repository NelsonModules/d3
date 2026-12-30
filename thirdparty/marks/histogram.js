// Histogram render template for the Nelson d3 toolbox.
// data = { values: [...] }. Binning is done here with d3.bin.
(svg, data, config, d3, nelson) => {
  const ctx = nelson.frame(svg, config);
  const vals = data.values || [];
  const x = d3.scaleLinear().domain(config.xDomain || d3.extent(vals)).nice().range([0, ctx.innerW]);
  const binner = d3.bin().domain(x.domain());
  if (config.bins > 0) { binner.thresholds(config.bins); }
  const bins = binner(vals);
  const y = d3.scaleLinear().domain([0, d3.max(bins, b => b.length)]).nice().range([ctx.innerH, 0]);
  nelson.axes(ctx, x, y, config);
  const fill = config.color || (config.colors ? config.colors[0] : "#5470c6");
  const tip = nelson.tip();
  ctx.g.selectAll("rect").data(bins).join("rect")
    .attr("x", d => x(d.x0) + 1).attr("y", d => y(d.length))
    .attr("width", d => Math.max(0, x(d.x1) - x(d.x0) - 1))
    .attr("height", d => ctx.innerH - y(d.length))
    .attr("fill", fill)
    .on("mousemove", (ev, d) => tip.show(ev, "[" + d.x0 + ", " + d.x1 + "): " + d.length))
    .on("mouseleave", () => tip.hide())
    .on("click", (ev, d) => nelson.emit("pointClick", { x0: d.x0, x1: d.x1, count: d.length }));
  nelson.interact(ctx, x);
}
