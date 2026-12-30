// Tree (node-link) render template for the Nelson d3 toolbox.
// data = root hierarchy { name, children: [ ... ] }.
(svg, data, config, d3, nelson) => {
  const ctx = nelson.frame(svg, config);
  const root = d3.hierarchy(data);
  const layout = d3.tree().size([ctx.innerH, ctx.innerW - 80]);
  layout(root);
  const color = nelson.colorScale(config, [0, 1, 2, 3, 4, 5]);
  ctx.g.selectAll("path.link").data(root.links()).join("path").attr("class", "link")
    .attr("fill", "none").attr("stroke", "#bbb").attr("stroke-width", 1.2)
    .attr("d", d3.linkHorizontal().x(d => d.y).y(d => d.x));
  const tip = nelson.tip();
  const node = ctx.g.selectAll("g.node").data(root.descendants()).join("g")
    .attr("class", "node").attr("transform", d => "translate(" + d.y + "," + d.x + ")");
  node.append("circle").attr("r", 5)
    .attr("fill", d => config.color || color(d.depth))
    .attr("stroke", "#fff").attr("stroke-width", 1)
    .on("mousemove", (ev, d) => tip.show(ev, d.data.name))
    .on("mouseleave", () => tip.hide())
    .on("click", (ev, d) => nelson.emit("pointClick", { name: d.data.name, depth: d.depth }));
  node.append("text").attr("dy", "0.32em")
    .attr("x", d => d.children ? -8 : 8)
    .attr("text-anchor", d => d.children ? "end" : "start")
    .attr("font-size", 11).attr("fill", "currentColor").text(d => d.data.name);
}
