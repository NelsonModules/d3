// waffle render template for the Nelson d3 toolbox.
(svg, data, config, d3, nelson) => {
  const W = +config.width || 460, H = +config.height || 460;
  if (config.title) { svg.append("text").attr("x", W/2).attr("y", 20).attr("text-anchor","middle").attr("font-size",16).attr("font-weight",600).attr("fill","currentColor").text(config.title); }
  const top = config.title ? 30 : 8;
  const items = data, total = d3.sum(items, d => d.value), cells = 100, cols = 10;
  const names = items.map(d => d.name), color = nelson.colorScale(config, names);
  const counts = items.map(d => Math.round(d.value / total * cells));
  const seq = [];
  items.forEach((d, ci) => { for (let n = 0; n < counts[ci]; n++) { seq.push(ci); } });
  while (seq.length < cells) { seq.push(-1); }
  const size = Math.min(W, H - top) / cols - 3;
  const g = svg.append("g").attr("transform", "translate(" + ((W - cols*(size+3))/2) + "," + top + ")");
  const tip = nelson.tip();
  g.selectAll("rect").data(d3.range(cells)).join("rect")
    .attr("x", i => (i % cols)*(size+3)).attr("y", i => (cols-1 - Math.floor(i/cols))*(size+3))
    .attr("width", size).attr("height", size).attr("rx", 2)
    .attr("fill", i => seq[i] >= 0 ? color(names[seq[i]]) : "#eee")
    .on("mousemove", (ev, i) => tip.show(ev, seq[i] >= 0 ? names[seq[i]] : "")).on("mouseleave", () => tip.hide());
  const lg = svg.append("g").attr("transform", "translate(" + ((W - cols*(size+3))/2) + "," + (top + cols*(size+3) + 8) + ")");
  const item = lg.selectAll("g").data(items).join("g").attr("transform", (d, i) => "translate(" + (i*90) + ",0)");
  item.append("rect").attr("width", 12).attr("height", 12).attr("rx", 2).attr("fill", d => color(d.name));
  item.append("text").attr("x", 16).attr("y", 11).attr("font-size", 11).attr("fill", "currentColor").text(d => d.name + " " + Math.round(d.value/total*100) + "%");
}
