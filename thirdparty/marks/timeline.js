// timeline render template for the Nelson d3 toolbox.
(svg, data, config, d3, nelson) => {
  const ctx = nelson.frame(svg, config);
  const tasks = data, names = tasks.map(t => t.name);
  const x = d3.scaleLinear().domain([d3.min(tasks, t => t.start), d3.max(tasks, t => t.end)]).nice().range([0, ctx.innerW]);
  const y = d3.scaleBand().domain(names).range([0, ctx.innerH]).padding(0.3);
  ctx.g.append("g").attr("transform", "translate(0," + ctx.innerH + ")").attr("fill", "currentColor").call(d3.axisBottom(x));
  ctx.g.append("g").attr("fill", "currentColor").call(d3.axisLeft(y));
  ctx.g.selectAll(".axis path, .axis line, g path, g line").attr("stroke", "currentColor").attr("stroke-opacity", 0.5);
  const color = nelson.colorScale(config, names);
  const tip = nelson.tip();
  ctx.g.selectAll("rect.task").data(tasks).join("rect").attr("class", "task")
    .attr("x", t => x(t.start)).attr("y", t => y(t.name)).attr("width", t => Math.max(1, x(t.end) - x(t.start)))
    .attr("height", y.bandwidth()).attr("rx", 3).attr("fill", t => color(t.name))
    .on("mousemove", (ev, t) => tip.show(ev, t.name + ": " + t.start + " - " + t.end)).on("mouseleave", () => tip.hide());
}
