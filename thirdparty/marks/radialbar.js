// radialbar render template for the Nelson d3 toolbox (generated from the gallery example).
(svg, data, config, d3, nelson) => {
  const W = +config.width || 560, H = +config.height || 560, R = Math.min(W, H)/2 - 20, R0 = 50;
  if (config.title) { svg.append("text").attr("x", W/2).attr("y", 20).attr("text-anchor","middle").attr("font-size",16).attr("font-weight",600).attr("fill","currentColor").text(config.title); }
  const g = svg.append("g").attr("transform", "translate(" + (W/2) + "," + (H/2+8) + ")");
  const names = data.names, vals = data.values;
  const x = d3.scaleBand().domain(names).range([0, 2*Math.PI]).padding(0.08);
  const y = d3.scaleRadial().domain([0, d3.max(vals)]).range([R0, R]);
  const color = nelson.colorScale(config, names);
  const arc = d3.arc().innerRadius(R0).outerRadius((d,i) => y(vals[i])).startAngle((d,i) => x(names[i])).endAngle((d,i) => x(names[i]) + x.bandwidth()).padAngle(0.02).padRadius(R0);
  const tip = nelson.tip();
  g.selectAll("path").data(names).join("path").attr("d", arc).attr("fill", (d,i) => color(names[i]))
    .on("mousemove", (ev,d,i) => tip.show(ev, d + ": " + vals[names.indexOf(d)])).on("mouseleave", () => tip.hide());
  g.selectAll("text.lab").data(names).join("text").attr("class","lab")
    .attr("transform", (d,i) => { const a = x(names[i]) + x.bandwidth()/2 - Math.PI/2; return "rotate(" + (a*180/Math.PI) + ") translate(" + (R+8) + ",0)" + (a > Math.PI/2 ? "rotate(180)" : ""); })
    .attr("text-anchor", (d,i) => { const a = x(names[i]) + x.bandwidth()/2 - Math.PI/2; return a > Math.PI/2 ? "end" : "start"; })
    .attr("dy","0.32em").attr("font-size", 11).attr("fill", "currentColor").text(d => d);
}
