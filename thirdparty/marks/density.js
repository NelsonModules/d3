// density render template for the Nelson d3 toolbox (generated from the gallery example).
(svg, data, config, d3, nelson) => {
  const ctx = nelson.frame(svg, config);
  const X = data.x, Y = data.y;
  const pts = X.map((xi,i) => [xi, Y[i]]);
  const x = d3.scaleLinear().domain(d3.extent(X)).nice().range([0, ctx.innerW]);
  const y = d3.scaleLinear().domain(d3.extent(Y)).nice().range([ctx.innerH, 0]);
  nelson.axes(ctx, x, y, config);
  const dens = d3.contourDensity().x(d => x(d[0])).y(d => y(d[1])).size([ctx.innerW, ctx.innerH]).bandwidth(18).thresholds(14)(pts);
  const color = d3.scaleSequential(d3.interpolateYlGnBu).domain(d3.extent(dens, d => d.value));
  ctx.g.selectAll("path").data(dens).join("path").attr("d", d3.geoPath()).attr("fill", d => color(d.value)).attr("stroke", "#fff").attr("stroke-opacity", 0.3);
  ctx.g.selectAll("circle").data(pts).join("circle").attr("cx", d => x(d[0])).attr("cy", d => y(d[1])).attr("r", 1).attr("fill", "#333").attr("fill-opacity", 0.3);
}
