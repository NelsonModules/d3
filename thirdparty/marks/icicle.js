// icicle render template for the Nelson d3 toolbox (generated from the gallery example).
(svg, data, config, d3, nelson) => {
  const W = +config.width || 760, H = +config.height || 480;
  if (config.title) { svg.append("text").attr("x", W/2).attr("y", 20).attr("text-anchor","middle").attr("font-size",16).attr("font-weight",600).attr("fill","currentColor").text(config.title); }
  const top = config.title ? 28 : 0;
  const root = d3.hierarchy(data).sum(d => d.value || 0).sort((a,b) => b.value - a.value);
  d3.partition().size([H - top, W])(root);
  const color = nelson.colorScale(config, (root.children||[]).map(d => d.data.name));
  const topName = d => { let n = d; while (n.depth > 1) n = n.parent; return n.data.name; };
  const g = svg.append("g").attr("transform", "translate(0," + top + ")");
  const tip = nelson.tip();
  const cell = g.selectAll("g").data(root.descendants().filter(d => d.depth)).join("g")
    .attr("transform", d => "translate(" + d.y0 + "," + d.x0 + ")");
  cell.append("rect").attr("width", d => d.y1 - d.y0 - 1).attr("height", d => d.x1 - d.x0 - 1)
    .attr("fill", d => color(topName(d))).attr("fill-opacity", d => 1.1 - d.depth*0.15)
    .on("mousemove", (ev,d) => tip.show(ev, d.data.name + ": " + d.value)).on("mouseleave", () => tip.hide());
  cell.append("text").attr("x", 4).attr("y", 13).attr("font-size", 11).attr("fill", "#fff")
    .text(d => (d.x1 - d.x0 > 16) ? d.data.name : "");
}
