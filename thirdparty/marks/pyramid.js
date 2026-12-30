// pyramid render template for the Nelson d3 toolbox.
(svg, data, config, d3, nelson) => {
  const ctx = nelson.frame(svg, config);
  const ages = data.ages, male = data.male, female = data.female;
  const maxv = d3.max(ages.map((a, i) => Math.max(male[i], female[i]))) || 1;
  const y = d3.scaleBand().domain(ages.slice().reverse()).range([0, ctx.innerH]).padding(0.12);
  const cx = ctx.innerW / 2, half = cx - 30;
  const x = d3.scaleLinear().domain([0, maxv]).range([0, half]);
  const cM = (config.colors && config.colors[0]) || "#5470c6";
  const cF = (config.colors && config.colors[1]) || "#ee6666";
  const tip = nelson.tip();
  ctx.g.selectAll("rect.m").data(ages).join("rect").attr("class", "m")
    .attr("x", (d, i) => cx - x(male[i])).attr("y", d => y(d))
    .attr("width", (d, i) => x(male[i])).attr("height", y.bandwidth()).attr("fill", cM)
    .on("mousemove", (ev, d) => tip.show(ev, "M " + d + ": " + male[ages.indexOf(d)])).on("mouseleave", () => tip.hide());
  ctx.g.selectAll("rect.f").data(ages).join("rect").attr("class", "f")
    .attr("x", cx).attr("y", d => y(d))
    .attr("width", (d, i) => x(female[i])).attr("height", y.bandwidth()).attr("fill", cF)
    .on("mousemove", (ev, d) => tip.show(ev, "F " + d + ": " + female[ages.indexOf(d)])).on("mouseleave", () => tip.hide());
  ctx.g.selectAll("text.age").data(ages).join("text").attr("class", "age")
    .attr("x", cx).attr("y", d => y(d) + y.bandwidth() / 2).attr("dy", "0.32em")
    .attr("text-anchor", "middle").attr("font-size", 9).attr("fill", "currentColor").text(d => d);
  ctx.g.append("g").attr("transform", "translate(" + cx + "," + ctx.innerH + ")").attr("fill", "currentColor")
    .call(d3.axisBottom(x).ticks(4));
  ctx.g.append("g").attr("transform", "translate(" + cx + "," + ctx.innerH + ")").attr("fill", "currentColor")
    .call(d3.axisBottom(d3.scaleLinear().domain([0, maxv]).range([0, -half])).ticks(4));
  ctx.g.append("text").attr("x", cx - half / 2).attr("y", -6).attr("text-anchor", "middle").attr("font-size", 12).attr("fill", cM).text("Male");
  ctx.g.append("text").attr("x", cx + half / 2).attr("y", -6).attr("text-anchor", "middle").attr("font-size", 12).attr("fill", cF).text("Female");
}
