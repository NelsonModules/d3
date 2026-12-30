// Line chart render template for the Nelson d3 toolbox.
// data = { x: [...], series: [ { name, y: [...] }, ... ] }.
(svg, data, config, d3, nelson) => {
  const ctx = nelson.frame(svg, config);
  const X = data.x || [];
  const series = data.series || [];
  const names = series.map((s, i) => (config.names && config.names[i]) || s.name);
  const x = (config.xType === "time" ? d3.scaleTime() : d3.scaleLinear())
    .domain(config.xDomain || d3.extent(X)).range([0, ctx.innerW]);
  const allY = series.reduce((a, s) => a.concat(s.y), []);
  const y = d3.scaleLinear()
    .domain(config.yDomain || [Math.min(0, d3.min(allY)), d3.max(allY)])
    .nice().range([ctx.innerH, 0]);
  nelson.axes(ctx, x, y, config);
  const color = nelson.colorScale(config, names);
  const line = d3.line().x((d, i) => x(X[i])).y(d => y(d)).curve(d3.curveMonotoneX);
  const dur = nelson.dur(config);
  series.forEach((s, si) => {
    const path = ctx.g.append("path").attr("fill", "none").attr("data-series", si)
      .attr("stroke", config.color || color(names[si]))
      .attr("stroke-width", 2).attr("d", line(s.y));
    if (dur > 0) {
      const len = path.node().getTotalLength();
      path.attr("stroke-dasharray", len + " " + len).attr("stroke-dashoffset", len)
        .transition().duration(dur).ease(d3.easeCubicInOut)
        .attr("stroke-dashoffset", 0)
        .on("end", function () { d3.select(this).attr("stroke-dasharray", null); });
    }
  });
  const tip = nelson.tip();
  const showDots = series.length > 1 || X.length <= 60;
  series.forEach((s, si) => {
    ctx.g.selectAll("circle.s" + si)
      .data(s.y.map((v, i) => ({ v: v, i: i }))).join("circle")
      .attr("class", "s" + si).attr("data-series", si).attr("r", 3)
      .attr("cx", d => x(X[d.i])).attr("cy", d => y(d.v))
      .attr("fill", config.color || color(names[si]))
      .attr("opacity", showDots ? 1 : 0)
      .on("mousemove", (ev, d) => tip.show(ev, (series.length > 1 ? names[si] + " / " : "") + X[d.i] + ": " + d.v))
      .on("mouseleave", () => tip.hide())
      .on("click", (ev, d) => nelson.emit("pointClick", {
        seriesIndex: si + 1, dataIndex: d.i + 1, series: names[si], x: X[d.i], value: d.v
      }));
  });
  if (series.length > 1 && config.legend !== false) {
    nelson.legend(ctx, names, color);
  }
  nelson.interact(ctx, x);
}
