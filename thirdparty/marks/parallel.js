// parallel render template for the Nelson d3 toolbox (generated from the gallery example).
(svg, data, config, d3, nelson) => {
  const ctx = nelson.frame(svg, config);
  const dims = data.dims, rows = data.rows, group = data.group;
  const xdim = d3.scalePoint().domain(dims).range([0, ctx.innerW]);
  const ys = dims.map((d, j) => d3.scaleLinear().domain(d3.extent(rows, r => r[j])).nice().range([ctx.innerH, 0]));
  const color = nelson.colorScale(config, [1,2,3]);
  const line = d3.line();
  ctx.g.selectAll("path").data(rows).join("path").attr("fill","none").attr("stroke", (r,i) => color(group[i])).attr("stroke-opacity", 0.5)
    .attr("d", r => line(dims.map((d,j) => [xdim(d), ys[j](r[j])])));
  dims.forEach((d, j) => {
    const ax = ctx.g.append("g").attr("transform", "translate(" + xdim(d) + ",0)").attr("fill","currentColor");
    ax.call(d3.axisLeft(ys[j]).ticks(5));
    ax.append("text").attr("y", -8).attr("text-anchor","middle").attr("font-size",11).attr("font-weight",600).attr("fill","currentColor").text(d);
  });
}
