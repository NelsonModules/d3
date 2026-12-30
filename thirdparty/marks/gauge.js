// gauge render template for the Nelson d3 toolbox.
(svg, data, config, d3, nelson) => {
  const W = +config.width || 420, H = +config.height || 300;
  if (config.title) { svg.append("text").attr("x", W/2).attr("y", 20).attr("text-anchor","middle").attr("font-size",16).attr("font-weight",600).attr("fill","currentColor").text(config.title); }
  // The arc spans +/-135 degrees: it is R high above its center and 0.71 R below.
  const top = config.title ? 32 : 8;
  const R = Math.min(W / 2 - 10, (H - top - 8) / 1.71);
  const g = svg.append("g").attr("transform", "translate(" + (W/2) + "," + (top + R) + ")");
  const a0 = -Math.PI*0.75, a1 = Math.PI*0.75;
  const vmin = data.min, vmax = data.max, val = data.value;
  const scale = d3.scaleLinear().domain([vmin, vmax]).range([a0, a1]).clamp(true);
  const arc = d3.arc().innerRadius(R-18).outerRadius(R);
  g.append("path").attr("d", arc.startAngle(a0).endAngle(a1)()).attr("fill", "#eee");
  const frac = (val - vmin) / (vmax - vmin);
  const col = frac < 0.4 ? "#3ba272" : (frac < 0.75 ? "#fac858" : "#ee6666");
  g.append("path").attr("d", arc.startAngle(a0).endAngle(scale(val))()).attr("fill", col);
  const ang = scale(val);
  g.append("line").attr("x1", 0).attr("y1", 0).attr("x2", (R-26)*Math.sin(ang)).attr("y2", -(R-26)*Math.cos(ang)).attr("stroke", "#333").attr("stroke-width", 3).attr("stroke-linecap", "round");
  g.append("circle").attr("r", 6).attr("fill", "#333");
  g.append("text").attr("y", 34).attr("text-anchor", "middle").attr("font-size", 24).attr("font-weight", 700).attr("fill", "currentColor").text(Math.round(val));
}
