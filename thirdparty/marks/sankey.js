// Sankey diagram render template for the Nelson d3 toolbox.
// data = { nodes: [ { name } ], links: [ { source, target, value } ] } with
// 0-based source/target indices. Needs the d3-sankey add-on (library 'sankey').
(svg, data, config, d3, nelson) => {
  const ctx = nelson.frame(svg, config);
  if (typeof d3.sankey !== "function") {
    ctx.g.append("text").attr("fill", "currentColor")
      .text("d3-sankey add-on is not loaded.");
    return;
  }
  const nodes = (data.nodes || []).map(d => Object.assign({}, d));
  const links = (data.links || []).map(d => Object.assign({}, d));
  const sankey = d3.sankey().nodeWidth(16).nodePadding(12)
    .extent([[1, 1], [ctx.innerW - 1, ctx.innerH - 1]]);
  const graph = sankey({ nodes: nodes, links: links });
  const names = nodes.map(d => d.name);
  const color = nelson.colorScale(config, names);
  const tip = nelson.tip();
  ctx.g.append("g").attr("fill", "none").selectAll("path").data(graph.links).join("path")
    .attr("d", d3.sankeyLinkHorizontal())
    .attr("stroke", d => color(d.source.name))
    .attr("stroke-opacity", 0.4)
    .attr("stroke-width", d => Math.max(1, d.width))
    .on("mousemove", (ev, d) => tip.show(ev, d.source.name + " -> " + d.target.name + ": " + d.value))
    .on("mouseleave", () => tip.hide());
  const node = ctx.g.append("g").selectAll("g").data(graph.nodes).join("g");
  node.append("rect").attr("x", d => d.x0).attr("y", d => d.y0)
    .attr("width", d => d.x1 - d.x0).attr("height", d => Math.max(1, d.y1 - d.y0))
    .attr("fill", d => color(d.name)).attr("stroke", "#fff")
    .on("mousemove", (ev, d) => tip.show(ev, d.name + ": " + d.value))
    .on("mouseleave", () => tip.hide())
    .on("click", (ev, d) => nelson.emit("pointClick", { name: d.name, value: d.value }));
  node.append("text").attr("x", d => d.x0 < ctx.innerW / 2 ? d.x1 + 6 : d.x0 - 6)
    .attr("y", d => (d.y0 + d.y1) / 2).attr("dy", "0.32em")
    .attr("text-anchor", d => d.x0 < ctx.innerW / 2 ? "start" : "end")
    .attr("font-size", 11).attr("fill", "currentColor").text(d => d.name);
}
