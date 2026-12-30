// dendrogram render template for the Nelson d3 toolbox (generated from the gallery example).
(svg, data, config, d3, nelson) => {
  const W = +config.width || 620, H = +config.height || 620, R = Math.min(W, H)/2 - 60;
  if (config.title) { svg.append("text").attr("x", W/2).attr("y", 20).attr("text-anchor","middle").attr("font-size",16).attr("font-weight",600).attr("fill","currentColor").text(config.title); }
  const g = svg.append("g").attr("transform", "translate(" + (W/2) + "," + (H/2) + ")");
  const root = d3.hierarchy(data);
  d3.cluster().size([2*Math.PI, R])(root);
  const link = d3.linkRadial().angle(d => d.x).radius(d => d.y);
  g.selectAll("path").data(root.links()).join("path").attr("fill","none").attr("stroke","#bbb").attr("d", link);
  const node = g.selectAll("g.node").data(root.descendants()).join("g").attr("class","node")
    .attr("transform", d => "rotate(" + (d.x*180/Math.PI - 90) + ") translate(" + d.y + ",0)");
  node.append("circle").attr("r", 3).attr("fill", d => d.children ? "#5470c6" : "#333");
  node.append("text").attr("dy","0.31em").attr("x", d => d.x < Math.PI ? 6 : -6).attr("text-anchor", d => d.x < Math.PI ? "start" : "end")
    .attr("transform", d => d.x >= Math.PI ? "rotate(180)" : null).attr("font-size", 10).attr("fill","currentColor").text(d => d.data.name);
}
