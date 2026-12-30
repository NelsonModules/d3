// radar render template for the Nelson d3 toolbox.
(svg, data, config, d3, nelson) => {
  const W = +config.width || 560, H = +config.height || 560;
  if (config.title) { svg.append("text").attr("x", W/2).attr("y", 20).attr("text-anchor","middle").attr("font-size",16).attr("font-weight",600).attr("fill","currentColor").text(config.title); }
  const top = config.title ? 28 : 0;
  const axes = data.axes, series = data.series, k = axes.length;
  const R = Math.min(W, H - top) / 2 - 44;
  const g = svg.append("g").attr("transform", "translate(" + (W/2) + "," + (top + (H-top)/2) + ")");
  const maxv = d3.max(series, s => d3.max(s.values)) || 1;
  const r = d3.scaleLinear().domain([0, maxv]).range([0, R]);
  const ang = i => (Math.PI*2*i/k) - Math.PI/2;
  const rings = 4;
  for (let gi = 1; gi <= rings; gi++) {
    const rr = R*gi/rings;
    const pts = d3.range(k).map(i => [rr*Math.cos(ang(i)), rr*Math.sin(ang(i))]);
    g.append("polygon").attr("points", pts.map(p => p.join(",")).join(" ")).attr("fill", "none").attr("stroke", "#ddd");
  }
  axes.forEach((a, i) => {
    g.append("line").attr("x1", 0).attr("y1", 0).attr("x2", R*Math.cos(ang(i))).attr("y2", R*Math.sin(ang(i))).attr("stroke", "#ddd");
    g.append("text").attr("x", (R+16)*Math.cos(ang(i))).attr("y", (R+16)*Math.sin(ang(i))).attr("text-anchor", "middle").attr("dy", "0.32em").attr("font-size", 11).attr("fill", "currentColor").text(a);
  });
  const color = nelson.colorScale(config, series.map(s => s.name));
  const tip = nelson.tip();
  series.forEach(s => {
    const pts = s.values.map((v, i) => [r(v)*Math.cos(ang(i)), r(v)*Math.sin(ang(i))]);
    g.append("polygon").attr("points", pts.map(p => p.join(",")).join(" ")).attr("fill", color(s.name)).attr("fill-opacity", 0.25).attr("stroke", color(s.name)).attr("stroke-width", 2)
      .on("mousemove", ev => tip.show(ev, s.name)).on("mouseleave", () => tip.hide());
  });
}
