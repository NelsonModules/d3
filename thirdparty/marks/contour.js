// Contour plot render template for the Nelson d3 toolbox.
// data = { values: [...], w, h } in row-major order. Iso-bands via d3.contours.
(svg, data, config, d3, nelson) => {
  const W = +config.width || 640;
  const H = +config.height || 520;
  const top = config.title ? 28 : 4;
  if (config.title) {
    svg.append("text").attr("x", W / 2).attr("y", 19).attr("text-anchor", "middle")
      .attr("font-size", 16).attr("font-weight", 600).attr("fill", "currentColor")
      .text(config.title);
  }
  const vals = data.values || [];
  const w = data.w, h = data.h;
  const n = config.thresholds || 12;
  const contours = d3.contours().size([w, h]).thresholds(n)(vals);
  const interp = d3["interpolate" + (config.scheme || "Viridis")] || d3.interpolateViridis;
  const color = d3.scaleSequential(interp).domain(d3.extent(vals));
  const s = Math.min((W - 8) / w, (H - top - 4) / h);
  const ox = (W - s * w) / 2;
  const oy = top + (H - top - s * h) / 2;
  const path = d3.geoPath(d3.geoIdentity().scale(s).translate([ox, oy]));
  const tip = nelson.tip();
  svg.append("g").selectAll("path").data(contours).join("path")
    .attr("d", path).attr("fill", d => color(d.value))
    .attr("stroke", "rgba(0,0,0,0.15)").attr("stroke-width", 0.3)
    .on("mousemove", (ev, d) => tip.show(ev, "level " + d.value))
    .on("mouseleave", () => tip.hide());
}
