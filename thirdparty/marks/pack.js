// pack render template for the Nelson d3 toolbox (generated from the gallery example).
(svg, data, config, d3, nelson) => {
  const W = +config.width || 640, H = +config.height || 640;
  if (config.title) { svg.append("text").attr("x", W/2).attr("y", 20).attr("text-anchor","middle").attr("font-size",16).attr("font-weight",600).attr("fill","currentColor").text(config.title); }
  const top = config.title ? 28 : 0;
  const root = d3.hierarchy(data).sum(d => d.value || 0).sort((a,b) => b.value - a.value);
  d3.pack().size([W, H - top]).padding(3)(root);
  const color = nelson.colorScale(config, (root.children||[]).map(d => d.data.name));
  const topName = d => { let n = d; while (n.depth > 1) n = n.parent; return n.data.name; };
  const g = svg.append("g").attr("transform", "translate(0," + top + ")");
  const tip = nelson.tip();
  g.selectAll("circle").data(root.descendants()).join("circle")
    .attr("cx", d => d.x).attr("cy", d => d.y).attr("r", d => d.r)
    .attr("fill", d => d.children ? "#f3f3f3" : color(topName(d)))
    .attr("stroke", d => d.children ? "#ddd" : "none")
    .on("mousemove", (ev,d) => tip.show(ev, d.data.name + (d.value ? ": " + d.value : "")))
    .on("mouseleave", () => tip.hide());
  g.selectAll("text.lab").data(root.leaves()).join("text").attr("class","lab")
    .attr("x", d => d.x).attr("y", d => d.y).attr("text-anchor","middle").attr("dy","0.32em")
    .attr("font-size", 10).attr("fill", "#fff").text(d => d.r > 14 ? d.data.name : "");
}
