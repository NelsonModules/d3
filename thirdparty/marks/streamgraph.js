// streamgraph render template for the Nelson d3 toolbox (generated from the gallery example).
(svg, data, config, d3, nelson) => {
  const ctx = nelson.frame(svg, config);
  const names = config.names || data.names, layers = data.layers, T = data.T;
  const rows = d3.range(T).map(ti => { const o = {}; names.forEach((nm,si) => o[nm] = layers[si][ti]); return o; });
  const series = d3.stack().keys(names).offset(d3.stackOffsetWiggle).order(d3.stackOrderInsideOut)(rows);
  const x = d3.scaleLinear().domain([0, T-1]).range([0, ctx.innerW]);
  const y = d3.scaleLinear().domain([d3.min(series, s => d3.min(s, d => d[0])), d3.max(series, s => d3.max(s, d => d[1]))]).range([ctx.innerH, 0]);
  const color = nelson.colorScale(config, names);
  const area = d3.area().x((d,i) => x(i)).y0(d => y(d[0])).y1(d => y(d[1])).curve(d3.curveBasis);
  const tip = nelson.tip();
  ctx.g.selectAll("path").data(series).join("path").attr("d", area).attr("fill", (d,i) => color(names[i]))
    .on("mousemove", (ev,d) => tip.show(ev, d.key)).on("mouseleave", () => tip.hide());
  nelson.legend(ctx, names, color);
}
