// calendar render template for the Nelson d3 toolbox (generated from the gallery example).
(svg, data, config, d3, nelson) => {
  const W = +config.width || 820, H = +config.height || 180;
  if (config.title) { svg.append("text").attr("x", W/2).attr("y", 16).attr("text-anchor","middle").attr("font-size",15).attr("font-weight",600).attr("fill","currentColor").text(config.title); }
  const year = data.year, vals = data.values;
  const cell = 15, ox = 36, oy = 30;
  const start = new Date(year, 0, 1);
  const color = d3.scaleSequential(d3.interpolateGreens).domain([d3.min(vals), d3.max(vals)]);
  const g = svg.append("g").attr("transform", "translate(" + ox + "," + oy + ")");
  const days = d3.timeDays(start, new Date(year + 1, 0, 1));
  const tip = nelson.tip();
  g.selectAll("rect").data(days).join("rect").attr("width", cell - 2).attr("height", cell - 2)
    .attr("x", dt => d3.timeWeek.count(start, dt) * cell).attr("y", dt => dt.getDay() * cell)
    .attr("rx", 2).attr("fill", (dt,i) => color(vals[i]))
    .on("mousemove", (ev,dt,i) => tip.show(ev, dt.toDateString())).on("mouseleave", () => tip.hide());
  const wd = ["Sun","Mon","Tue","Wed","Thu","Fri","Sat"];
  g.selectAll("text.wd").data(wd).join("text").attr("class","wd").attr("x", -6).attr("y", (d,i) => i*cell + 11)
    .attr("text-anchor","end").attr("font-size", 9).attr("fill","currentColor").text(d => d);
}
