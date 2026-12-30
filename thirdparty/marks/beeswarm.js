// beeswarm render template for the Nelson d3 toolbox (generated from the gallery example).
(svg, data, config, d3, nelson) => {
  const ctx = nelson.frame(svg, config);
  const vals = data.values;
  const x = d3.scaleLinear().domain(d3.extent(vals)).nice().range([0, ctx.innerW]);
  ctx.g.append("g").attr("transform", "translate(0," + (ctx.innerH/2) + ")").attr("fill","currentColor").call(d3.axisBottom(x));
  const nodes = vals.map(v => ({ v: v }));
  const sim = d3.forceSimulation(nodes).force("x", d3.forceX(d => x(d.v)).strength(1)).force("y", d3.forceY(ctx.innerH/2).strength(0.06)).force("collide", d3.forceCollide(4.2)).stop();
  for (let i = 0; i < 160; i++) sim.tick();
  const color = d3.scaleSequential(d3.interpolateViridis).domain(d3.extent(vals));
  const tip = nelson.tip();
  ctx.g.selectAll("circle").data(nodes).join("circle").attr("cx", d => d.x).attr("cy", d => d.y).attr("r", 3.6)
    .attr("fill", d => color(d.v)).attr("stroke","#fff").attr("stroke-width",0.5)
    .on("mousemove", (ev,d) => tip.show(ev, d.v.toFixed(2))).on("mouseleave", () => tip.hide());
}
