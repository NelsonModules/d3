// bump render template for the Nelson d3 toolbox.
(svg, data, config, d3, nelson) => {
  const ctx = nelson.frame(svg, config);
  // ranks[si] is the series' rank per period, precomputed in Nelson.
  const names = data.names, periods = data.periods, ranks = data.ranks;
  const nS = names.length;
  const x = d3.scalePoint().domain(periods).range([0, ctx.innerW]);
  const y = d3.scalePoint().domain(d3.range(1, nS + 1)).range([0, ctx.innerH]).padding(0.5);
  ctx.g.append("g").attr("transform", "translate(0," + ctx.innerH + ")").attr("fill", "currentColor").call(d3.axisBottom(x));
  const color = nelson.colorScale(config, names);
  const line = d3.line().x((d, i) => x(periods[i])).y(d => y(d)).curve(d3.curveMonotoneX);
  const tip = nelson.tip();
  names.forEach((nm, si) => {
    const seq = ranks[si];
    ctx.g.append("path").attr("fill", "none").attr("stroke", color(nm)).attr("stroke-width", 3).attr("d", line(seq));
    ctx.g.selectAll("circle.s" + si).data(seq).join("circle").attr("class", "s" + si)
      .attr("cx", (d, i) => x(periods[i])).attr("cy", d => y(d)).attr("r", 5).attr("fill", color(nm))
      .on("mousemove", (ev, d, i) => tip.show(ev, nm + " rank " + d)).on("mouseleave", () => tip.hide());
    ctx.g.append("text").attr("x", -6).attr("y", y(seq[0])).attr("dy", "0.32em").attr("text-anchor", "end")
      .attr("font-size", 11).attr("fill", "currentColor").text(nm);
  });
}
