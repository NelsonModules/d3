// bubble render template for the Nelson d3 toolbox (generated from the gallery example).
(svg, data, config, d3, nelson) => {
  const W = +config.width || 640, H = +config.height || 520;
  if (config.title) { svg.append("text").attr("x", W/2).attr("y", 20).attr("text-anchor","middle").attr("font-size",16).attr("font-weight",600).attr("fill","currentColor").text(config.title); }
  const top = config.title ? 28 : 0;
  const root = d3.hierarchy(data).sum(d => d.value || 0);
  d3.pack().size([W, H - top]).padding(4)(root);
  const leaves = root.leaves();
  const color = nelson.colorScale(config, leaves.map(d => d.data.name));
  const g = svg.append("g").attr("transform", "translate(0," + top + ")");
  const tip = nelson.tip();
  const node = g.selectAll("g").data(leaves).join("g").attr("transform", d => "translate(" + d.x + "," + d.y + ")");
  node.append("circle").attr("r", d => d.r).attr("fill", d => color(d.data.name)).attr("fill-opacity", 0.85)
    .on("mousemove", (ev,d) => tip.show(ev, d.data.name + ": " + d.data.value)).on("mouseleave", () => tip.hide());
  node.append("text").attr("text-anchor","middle").attr("dy","0.32em").attr("font-size", 11).attr("fill","#fff").text(d => d.r > 16 ? d.data.name : "");
}
