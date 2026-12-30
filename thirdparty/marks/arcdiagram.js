// arcdiagram render template for the Nelson d3 toolbox (generated from the gallery example).
(svg, data, config, d3, nelson) => {
  const W = +config.width || 760, H = +config.height || 300;
  if (config.title) { svg.append("text").attr("x", W/2).attr("y", 18).attr("text-anchor","middle").attr("font-size",16).attr("font-weight",600).attr("fill","currentColor").text(config.title); }
  const nodes = data.nodes, links = data.links;
  const m = 30, baseY = H - 60;
  const x = d3.scalePoint().domain(d3.range(nodes.length)).range([m, W - m]);
  const color = nelson.colorScale(config, d3.range(nodes.length));
  const g = svg.append("g");
  g.selectAll("path").data(links).join("path").attr("fill","none").attr("stroke", d => color(d[0]))
    .attr("stroke-opacity", 0.5).attr("stroke-width", 1.5)
    .attr("d", d => { const x1 = x(d[0]), x2 = x(d[1]), r = Math.abs(x2 - x1) / 2; return "M" + x1 + "," + baseY + " A" + r + "," + r + " 0 0," + (x1 < x2 ? 1 : 0) + " " + x2 + "," + baseY; });
  const tip = nelson.tip();
  g.selectAll("circle").data(d3.range(nodes.length)).join("circle").attr("cx", i => x(i)).attr("cy", baseY).attr("r", 6)
    .attr("fill", i => color(i)).on("mousemove", (ev,i) => tip.show(ev, nodes[i])).on("mouseleave", () => tip.hide());
  g.selectAll("text.lab").data(d3.range(nodes.length)).join("text").attr("class","lab")
    .attr("x", i => x(i)).attr("y", baseY + 20).attr("text-anchor","middle").attr("font-size", 11).attr("fill","currentColor").text(i => nodes[i]);
}
