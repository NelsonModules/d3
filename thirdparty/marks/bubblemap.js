// bubblemap render template for the Nelson d3 toolbox.
(svg, data, config, d3, nelson) => {
  const W = +config.width || 820, H = +config.height || 440;
  if (config.title) { svg.append("text").attr("x", W / 2).attr("y", 18).attr("text-anchor", "middle").attr("font-size", 16).attr("font-weight", 600).attr("fill", "currentColor").text(config.title); }
  const top = config.title ? 24 : 0;

  const world = window.__nlsWorld;
  if (!world) { svg.append("text").attr("x", 10).attr("y", 30).attr("fill", "currentColor").text("world map not loaded (library 'worldmap')."); return; }
  const proj = d3.geoNaturalEarth1().fitExtent([[2, top + 2], [W - 2, H - 2]], world);
  const path = d3.geoPath(proj);
  svg.append("g").selectAll("path").data(world.features).join("path").attr("d", f => path(f.geometry))
    .attr("fill", "#eaeaea").attr("stroke", "#fff").attr("stroke-width", 0.4);

  const lon = data.lon, lat = data.lat, vals = data.values;
  const r = d3.scaleSqrt().domain([0, d3.max(vals) || 1]).range([0, 26]);
  const tip = nelson.tip();
  const bb = svg.append("g");
  lon.forEach((lo, i) => {
    const p = proj([lo, lat[i]]); if (!p) return;
    bb.append("circle").attr("cx", p[0]).attr("cy", p[1]).attr("r", r(vals[i]))
      .attr("fill", "#5470c6").attr("fill-opacity", 0.55).attr("stroke", "#3a53a0").attr("stroke-width", 0.6)
      .on("mousemove", ev => tip.show(ev, vals[i])).on("mouseleave", () => tip.hide());
  });
}
