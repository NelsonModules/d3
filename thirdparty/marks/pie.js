// Pie / donut render template for the Nelson d3 toolbox.
// data = [ { name, value }, ... ]. config.donut adds a hole (config.inner ratio).
(svg, data, config, d3, nelson) => {
  const W = +config.width || 560;
  const H = +config.height || 460;
  const top = config.title ? 30 : 8;
  if (config.title) {
    svg.append("text").attr("x", W / 2).attr("y", 20).attr("text-anchor", "middle")
      .attr("font-size", 16).attr("font-weight", 600).attr("fill", "currentColor")
      .text(config.title);
  }
  const items = data || [];
  const names = items.map(d => d.name);
  const R = Math.min(W, H - top) / 2 - 10;
  const g = svg.append("g").attr("transform", "translate(" + (W / 2) + "," + (top + (H - top) / 2) + ")");
  const color = nelson.colorScale(config, names);
  const pie = d3.pie().value(d => d.value).sort(null);
  const arcs = pie(items);
  const inner = config.donut ? R * (config.inner || 0.58) : 0;
  const arc = d3.arc().innerRadius(inner).outerRadius(R);
  const labelArc = d3.arc().innerRadius(R * 0.7).outerRadius(R * 0.7);
  const totalV = d3.sum(items, d => d.value) || 1;
  const tip = nelson.tip();
  const dur = nelson.dur(config);
  const slices = g.selectAll("path").data(arcs).join("path")
    .attr("fill", (d, i) => color(d.data.name))
    .attr("stroke", "#fff").attr("stroke-width", 1)
    .on("mousemove", (ev, d) => tip.show(ev, d.data.name + ": " + d.data.value + " (" + Math.round(d.data.value / totalV * 100) + "%)"))
    .on("mouseleave", () => tip.hide())
    .on("click", (ev, d) => nelson.emit("pointClick", { name: d.data.name, value: d.data.value, dataIndex: items.indexOf(d.data) + 1 }));
  if (dur > 0) {
    slices.transition().duration(dur).attrTween("d", function (d) {
      const i = d3.interpolate({ startAngle: 0, endAngle: 0 }, { startAngle: d.startAngle, endAngle: d.endAngle });
      return t => arc(i(t));
    });
  } else {
    slices.attr("d", arc);
  }
  g.selectAll("text.lab").data(arcs.filter(d => (d.endAngle - d.startAngle) > 0.25)).join("text")
    .attr("class", "lab").attr("transform", d => "translate(" + labelArc.centroid(d) + ")")
    .attr("text-anchor", "middle").attr("font-size", 11).attr("fill", "#fff")
    .text(d => d.data.name);
}
