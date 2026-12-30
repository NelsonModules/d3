// Force-directed graph render template for the Nelson d3 toolbox.
// data = { nodes: [ { id } ], links: [ { source, target, value } ] }.
// Static by default (the layout is settled synchronously so exports are stable);
// with animate on, the simulation runs live in the page.
(svg, data, config, d3, nelson) => {
  const W = +config.width || 720;
  const H = +config.height || 540;
  if (config.title) {
    svg.append("text").attr("x", W / 2).attr("y", 20).attr("text-anchor", "middle")
      .attr("font-size", 16).attr("font-weight", 600).attr("fill", "currentColor")
      .text(config.title);
  }
  const nodes = (data.nodes || []).map(d => Object.assign({}, d));
  const links = (data.links || []).map(d => Object.assign({}, d));
  const g = svg.append("g");
  const color = nelson.colorScale(config, nodes.map(d => d.id));
  const tip = nelson.tip();
  const link = g.selectAll("line").data(links).join("line")
    .attr("stroke", "#999").attr("stroke-opacity", 0.5)
    .attr("stroke-width", d => Math.sqrt(d.value || 1));
  const node = g.selectAll("circle").data(nodes).join("circle")
    .attr("r", 8).attr("fill", d => config.color || color(d.id))
    .attr("stroke", "#fff").attr("stroke-width", 1.5)
    .on("mousemove", (ev, d) => tip.show(ev, d.id))
    .on("mouseleave", () => tip.hide())
    .on("click", (ev, d) => nelson.emit("pointClick", { id: d.id }));
  const label = g.selectAll("text.lab").data(nodes).join("text").attr("class", "lab")
    .attr("font-size", 11).attr("fill", "currentColor").text(d => d.id);
  function ticked() {
    link.attr("x1", d => d.source.x).attr("y1", d => d.source.y)
      .attr("x2", d => d.target.x).attr("y2", d => d.target.y);
    node.attr("cx", d => d.x).attr("cy", d => d.y);
    label.attr("x", d => d.x + 11).attr("y", d => d.y + 4);
  }
  const sim = d3.forceSimulation(nodes)
    .force("link", d3.forceLink(links).id(d => d.id).distance(44).strength(0.6))
    .force("charge", d3.forceManyBody().strength(-140))
    .force("center", d3.forceCenter(W / 2, H / 2))
    .force("collide", d3.forceCollide(16));
  if (nelson.animated(config)) {
    sim.on("tick", ticked);
  } else {
    sim.stop();
    for (let i = 0; i < 320; i++) { sim.tick(); }
    ticked();
  }
}
