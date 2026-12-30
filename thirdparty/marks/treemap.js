// Treemap render template for the Nelson d3 toolbox.
// data = root hierarchy { name, children: [ ... ] }; leaves carry a value.
(svg, data, config, d3, nelson) => {
  const W = +config.width || 760;
  const H = +config.height || 500;
  const top = config.title ? 28 : 0;
  if (config.title) {
    svg.append("text").attr("x", W / 2).attr("y", 19).attr("text-anchor", "middle")
      .attr("font-size", 16).attr("font-weight", 600).attr("fill", "currentColor")
      .text(config.title);
  }
  const root = d3.hierarchy(data).sum(d => d.value || 0).sort((a, b) => b.value - a.value);
  d3.treemap().size([W, H - top]).paddingInner(2).paddingTop(0)(root);
  const tops = (root.children || []).map(d => d.data.name);
  const color = nelson.colorScale(config, tops);
  const g = svg.append("g").attr("transform", "translate(0," + top + ")");
  const leaf = g.selectAll("g").data(root.leaves()).join("g")
    .attr("transform", d => "translate(" + d.x0 + "," + d.y0 + ")");
  const tip = nelson.tip();
  const topName = d => { let n = d; while (n.depth > 1) { n = n.parent; } return n.data.name; };
  leaf.append("rect").attr("width", d => d.x1 - d.x0).attr("height", d => d.y1 - d.y0)
    .attr("fill", d => color(topName(d))).attr("stroke", "#fff")
    .on("mousemove", (ev, d) => tip.show(ev, d.data.name + ": " + d.value))
    .on("mouseleave", () => tip.hide())
    .on("click", (ev, d) => nelson.emit("pointClick", { name: d.data.name, value: d.value }));
  leaf.append("text").attr("x", 4).attr("y", 14).attr("font-size", 11)
    .attr("fill", "#fff")
    .text(d => (d.x1 - d.x0 > 40 && d.y1 - d.y0 > 18) ? d.data.name : "");
}
