// Chord diagram render template for the Nelson d3 toolbox.
// data = { matrix: [[...], ...], names: [...] }.
(svg, data, config, d3, nelson) => {
  const W = +config.width || 620;
  const H = +config.height || 560;
  const top = config.title ? 28 : 0;
  if (config.title) {
    svg.append("text").attr("x", W / 2).attr("y", 19).attr("text-anchor", "middle")
      .attr("font-size", 16).attr("font-weight", 600).attr("fill", "currentColor")
      .text(config.title);
  }
  const matrix = data.matrix || [];
  const names = data.names || [];
  const R = Math.min(W, H - top) / 2 - 24;
  const g = svg.append("g").attr("transform", "translate(" + (W / 2) + "," + (top + (H - top) / 2) + ")");
  const chord = d3.chord().padAngle(0.05).sortSubgroups(d3.descending)(matrix);
  const color = nelson.colorScale(config, names);
  const arc = d3.arc().innerRadius(R).outerRadius(R + 14);
  const ribbon = d3.ribbon().radius(R);
  const tip = nelson.tip();
  const group = g.append("g").selectAll("g").data(chord.groups).join("g");
  group.append("path").attr("d", arc).attr("fill", d => color(names[d.index]))
    .attr("stroke", "#fff")
    .on("mousemove", (ev, d) => tip.show(ev, names[d.index]))
    .on("mouseleave", () => tip.hide())
    .on("click", (ev, d) => nelson.emit("pointClick", { name: names[d.index], index: d.index + 1 }));
  group.append("text").each(d => { d.angle = (d.startAngle + d.endAngle) / 2; })
    .attr("dy", "0.32em").attr("font-size", 11).attr("fill", "currentColor")
    .attr("transform", d => "rotate(" + (d.angle * 180 / Math.PI - 90) + ") translate(" + (R + 20) + ")"
      + (d.angle > Math.PI ? "rotate(180)" : ""))
    .attr("text-anchor", d => d.angle > Math.PI ? "end" : null)
    .text(d => names[d.index]);
  g.append("g").attr("fill-opacity", 0.7).selectAll("path").data(chord).join("path")
    .attr("d", ribbon).attr("fill", d => color(names[d.source.index]))
    .attr("stroke", "#fff");
}
