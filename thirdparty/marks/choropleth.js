// Choropleth world map render template for the Nelson d3 toolbox.
// data = [ { name, value }, ... ], joined on country name. Needs the bundled
// world GeoJSON (library 'worldmap', exposed as window.__nlsWorld).
(svg, data, config, d3, nelson) => {
  const W = +config.width || 820;
  const H = +config.height || 460;
  const top = config.title ? 28 : 0;
  if (config.title) {
    svg.append("text").attr("x", W / 2).attr("y", 19).attr("text-anchor", "middle")
      .attr("font-size", 16).attr("font-weight", 600).attr("fill", "currentColor")
      .text(config.title);
  }
  const world = window.__nlsWorld;
  if (!world) {
    svg.append("text").attr("x", 10).attr("y", 30).attr("fill", "currentColor")
      .text("world map is not loaded (library 'worldmap').");
    return;
  }
  const byName = {};
  (data || []).forEach(d => { byName[d.name] = d.value; });
  const vals = (data || []).map(d => d.value);
  const interp = d3["interpolate" + (config.scheme || "Blues")] || d3.interpolateBlues;
  const color = d3.scaleSequential(interp).domain([d3.min(vals), d3.max(vals)]);
  const projection = d3.geoNaturalEarth1().fitExtent([[2, top + 2], [W - 2, H - 2]], world);
  const path = d3.geoPath(projection);
  const tip = nelson.tip();
  // The bundled features carry no "type":"Feature", so draw the geometry.
  svg.append("g").selectAll("path").data(world.features).join("path")
    .attr("d", f => path(f.geometry))
    .attr("fill", f => {
      const v = byName[f.properties.name];
      return v == null ? "#e8e8e8" : color(v);
    })
    .attr("stroke", "#fff").attr("stroke-width", 0.4)
    .on("mousemove", (ev, f) => {
      const v = byName[f.properties.name];
      tip.show(ev, f.properties.name + (v == null ? "" : ": " + v));
    })
    .on("mouseleave", () => tip.hide())
    .on("click", (ev, f) => nelson.emit("pointClick", { name: f.properties.name, value: byName[f.properties.name] }));
}
