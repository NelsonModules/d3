// lollipop render template for the Nelson d3 toolbox (generated from the gallery example).
(svg, data, config, d3, nelson) => {
  const ctx = nelson.frame(svg, config);
  const names = data.names, vals = data.values;
  const x = d3.scaleBand().domain(names).range([0, ctx.innerW]).padding(0.5);
  const y = d3.scaleLinear().domain([0, d3.max(vals)]).nice().range([ctx.innerH, 0]);
  nelson.axes(ctx, x, y, config);
  const color = nelson.colorScale(config, names);
  const tip = nelson.tip();
  const cx = d => x(d) + x.bandwidth()/2;
  ctx.g.selectAll("line.stem").data(names).join("line").attr("class","stem")
    .attr("x1", cx).attr("x2", cx).attr("y1", ctx.innerH).attr("y2", (d,i) => y(vals[i])).attr("stroke", "#bbb").attr("stroke-width", 2);
  ctx.g.selectAll("circle").data(names).join("circle").attr("cx", cx).attr("cy", (d,i) => y(vals[i])).attr("r", 7)
    .attr("fill", (d,i) => color(d)).on("mousemove", (ev,d,i) => tip.show(ev, d + ": " + vals[names.indexOf(d)])).on("mouseleave", () => tip.hide());
}
