// sunburst render template for the Nelson d3 toolbox (generated from the gallery example).
(svg, data, config, d3, nelson) => {
  const W = +config.width || 640, H = +config.height || 640, R = Math.min(W, H) / 2 - 12;
  if (config.title) { svg.append("text").attr("x", W/2).attr("y", 20).attr("text-anchor","middle").attr("font-size",16).attr("font-weight",600).attr("fill","currentColor").text(config.title); }
  const g = svg.append("g").attr("transform", "translate(" + (W/2) + "," + (H/2 + 10) + ")");
  const root = d3.hierarchy(data).sum(d => d.value || 0).sort((a,b) => b.value - a.value);
  d3.partition().size([2*Math.PI, R])(root);
  const arc = d3.arc().startAngle(d => d.x0).endAngle(d => d.x1).innerRadius(d => d.y0).outerRadius(d => d.y1).padAngle(0.004);
  const color = nelson.colorScale(config, (root.children||[]).map(d => d.data.name));
  const topName = d => { let n = d; while (n.depth > 1) n = n.parent; return n.data.name; };
  const tip = nelson.tip();
  g.selectAll("path").data(root.descendants().filter(d => d.depth)).join("path")
    .attr("d", arc).attr("fill", d => color(topName(d))).attr("fill-opacity", d => 1.05 - d.depth*0.12).attr("stroke", "#fff")
    .on("mousemove", (ev,d) => tip.show(ev, d.ancestors().map(x=>x.data.name).reverse().join(" / ") + ": " + d.value))
    .on("mouseleave", () => tip.hide());
}
