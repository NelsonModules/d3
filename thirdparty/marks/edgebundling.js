// edgebundling render template for the Nelson d3 toolbox (generated from the gallery example).
(svg, data, config, d3, nelson) => {
  const W = +config.width || 640, H = +config.height || 640, R = Math.min(W, H)/2 - 70;
  if (config.title) { svg.append("text").attr("x", W/2).attr("y", 20).attr("text-anchor","middle").attr("font-size",16).attr("font-weight",600).attr("fill","currentColor").text(config.title); }
  const g = svg.append("g").attr("transform", "translate(" + (W/2) + "," + (H/2) + ")");
  const root = d3.hierarchy(data.tree);
  d3.cluster().size([2*Math.PI, R])(root);
  const byName = {}; root.leaves().forEach(d => byName[d.data.name] = d);
  const line = d3.lineRadial().curve(d3.curveBundle.beta(0.85)).radius(d => d.y).angle(d => d.x);
  g.selectAll("path").data(data.links).join("path").attr("fill","none").attr("stroke", "#5470c6").attr("stroke-opacity", 0.4).attr("stroke-width", 1.3)
    .attr("d", lk => { const a = byName[lk[0]], b = byName[lk[1]]; if (!a || !b) return null; return line(a.path(b)); });
  const node = g.selectAll("g.node").data(root.leaves()).join("g").attr("class","node")
    .attr("transform", d => "rotate(" + (d.x*180/Math.PI - 90) + ") translate(" + d.y + ",0)");
  node.append("circle").attr("r", 3).attr("fill", "#333");
  node.append("text").attr("dy", "0.31em").attr("x", d => d.x < Math.PI ? 6 : -6).attr("text-anchor", d => d.x < Math.PI ? "start" : "end")
    .attr("transform", d => d.x >= Math.PI ? "rotate(180)" : null).attr("font-size", 10).attr("fill","currentColor").text(d => d.data.name);
}
