// Scatter plot render template for the Nelson d3 toolbox.
// data = [ { x, y, r? }, ... ]. Channels x/y/r/series read config accessors.
(svg, data, config, d3, nelson) => {
  const ctx = nelson.frame(svg, config);
  const xA = nelson.acc(config.x != null ? config.x : "x");
  const yA = nelson.acc(config.y != null ? config.y : "y");
  const rA = config.r != null ? nelson.acc(config.r) : (config.size != null ? nelson.acc(config.size) : null);
  const sA = config.series != null ? nelson.acc(config.series) : null;
  const pts = data || [];
  const x = d3.scaleLinear().domain(config.xDomain || d3.extent(pts, xA)).nice().range([0, ctx.innerW]);
  const y = d3.scaleLinear().domain(config.yDomain || d3.extent(pts, yA)).nice().range([ctx.innerH, 0]);
  nelson.axes(ctx, x, y, config);
  let r = () => 4;
  if (rA) {
    const rs = d3.scaleSqrt().domain(d3.extent(pts, rA)).range([3, 18]);
    r = d => rs(rA(d));
  }
  const groups = sA ? Array.from(new Set(pts.map(sA))) : [];
  const color = nelson.colorScale(config, groups);
  const tip = nelson.tip();
  const dur = nelson.dur(config);
  const dots = ctx.g.selectAll("circle").data(pts).join("circle")
    .attr("cx", d => x(xA(d))).attr("cy", d => y(yA(d)))
    .attr("fill", d => config.color || (sA ? color(sA(d)) : (config.colors ? config.colors[0] : "#5470c6")))
    .attr("fill-opacity", 0.75).attr("stroke", "#fff").attr("stroke-width", 0.5)
    .on("mousemove", (ev, d) => tip.show(ev, "(" + xA(d) + ", " + yA(d) + ")"))
    .on("mouseleave", () => tip.hide())
    .on("click", (ev, d, i) => nelson.emit("pointClick", { x: xA(d), y: yA(d), dataIndex: pts.indexOf(d) + 1 }));
  if (dur > 0) {
    dots.attr("r", 0).transition().duration(dur).delay((d, i) => i * (dur / Math.max(1, pts.length)))
      .ease(d3.easeBackOut).attr("r", r);
  } else {
    dots.attr("r", r);
  }
  if (sA && groups.length > 1 && config.legend !== false) {
    nelson.legend(ctx, groups, color);
  }
  nelson.interact(ctx, x);
}
