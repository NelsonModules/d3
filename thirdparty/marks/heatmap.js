// Heatmap render template for the Nelson d3 toolbox.
// data = { matrix: [[...], ...], rows: [...], cols: [...] }.
(svg, data, config, d3, nelson) => {
  const ctx = nelson.frame(svg, config);
  const m = data.matrix || [];
  const rows = data.rows || [];
  const cols = data.cols || [];
  const x = d3.scaleBand().domain(cols).range([0, ctx.innerW]).padding(0.04);
  const y = d3.scaleBand().domain(rows).range([0, ctx.innerH]).padding(0.04);
  nelson.axes(ctx, x, y, config);
  const flat = [];
  m.forEach(r => r.forEach(v => flat.push(v)));
  const interp = d3["interpolate" + (config.scheme || "YlOrRd")] || d3.interpolateYlOrRd;
  const color = d3.scaleSequential(interp).domain(d3.extent(flat));
  const cells = [];
  m.forEach((row, ri) => row.forEach((v, ci) => cells.push({ ri: ri, ci: ci, v: v })));
  const tip = nelson.tip();
  ctx.g.selectAll("rect.cell").data(cells).join("rect").attr("class", "cell")
    .attr("x", d => x(cols[d.ci])).attr("y", d => y(rows[d.ri]))
    .attr("width", x.bandwidth()).attr("height", y.bandwidth())
    .attr("fill", d => color(d.v))
    .on("mousemove", (ev, d) => tip.show(ev, rows[d.ri] + " / " + cols[d.ci] + ": " + d.v))
    .on("mouseleave", () => tip.hide())
    .on("click", (ev, d) => nelson.emit("pointClick", { row: rows[d.ri], col: cols[d.ci], value: d.v }));
}
