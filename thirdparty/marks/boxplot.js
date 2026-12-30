// Box plot render template for the Nelson d3 toolbox.
// data = { groups: [ { name, min, q1, med, q3, max }, ... ] }.
// The five-number summary is computed in Nelson; the template only draws it.
(svg, data, config, d3, nelson) => {
  const ctx = nelson.frame(svg, config);
  const stats = data.groups;
  const names = stats.map(s => s.name);
  const x = d3.scaleBand().domain(names).range([0, ctx.innerW]).padding(0.4);
  const y = d3.scaleLinear().domain([d3.min(stats, s => s.min), d3.max(stats, s => s.max)]).nice().range([ctx.innerH, 0]);
  nelson.axes(ctx, x, y, config);
  const color = nelson.colorScale(config, names);
  const tip = nelson.tip();
  const bw = x.bandwidth();
  const G = ctx.g.selectAll("g.box").data(stats).join("g").attr("class", "box").attr("transform", d => "translate(" + x(d.name) + ",0)");
  G.append("line").attr("x1", bw / 2).attr("x2", bw / 2).attr("y1", d => y(d.min)).attr("y2", d => y(d.max)).attr("stroke", "#333");
  G.append("rect").attr("x", 0).attr("width", bw).attr("y", d => y(d.q3)).attr("height", d => y(d.q1) - y(d.q3))
    .attr("fill", d => color(d.name)).attr("stroke", "#333")
    .on("mousemove", (ev, d) => tip.show(ev, d.name + " med " + d.med.toFixed(1))).on("mouseleave", () => tip.hide());
  G.append("line").attr("x1", 0).attr("x2", bw).attr("y1", d => y(d.med)).attr("y2", d => y(d.med)).attr("stroke", "#333").attr("stroke-width", 2);
}
