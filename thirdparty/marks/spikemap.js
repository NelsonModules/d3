// spikemap render template for the Nelson d3 toolbox.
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
  const h = d3.scaleLinear().domain([0, d3.max(vals) || 1]).range([0, 60]);
  const tip = nelson.tip();
  const sp = svg.append("g");
  lon.forEach((lo, i) => {
    const p = proj([lo, lat[i]]); if (!p) return; const hh = h(vals[i]);
    sp.append("path").attr("d", "M" + (p[0] - 3) + "," + p[1] + " L" + p[0] + "," + (p[1] - hh) + " L" + (p[0] + 3) + "," + p[1] + " Z")
      .attr("fill", "#ee6666").attr("fill-opacity", 0.75).attr("stroke", "#c0392b").attr("stroke-width", 0.4)
      .on("mousemove", ev => tip.show(ev, vals[i])).on("mouseleave", () => tip.hide());
  });
}
