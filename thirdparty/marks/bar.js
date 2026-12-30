// Bar chart render template for the Nelson d3 toolbox.
// data = { categories: [...], series: [ { name, values: [...] }, ... ] }.
// Grouped bars when there are several series. Idiomatic D3: band scales, the
// data join, axes and a tooltip from the shared runtime helpers.
(svg, data, config, d3, nelson) => {
  const ctx = nelson.frame(svg, config);
  const cats = data.categories || [];
  const series = data.series || [];
  const names = series.map((s, i) => (config.names && config.names[i]) || s.name);
  const x0 = d3.scaleBand().domain(cats).range([0, ctx.innerW])
    .paddingInner(0.2).paddingOuter(0.1);
  const x1 = d3.scaleBand().domain(names).range([0, x0.bandwidth()]).padding(0.05);
  const maxv = d3.max(series, s => d3.max(s.values)) || 0;
  const minv = Math.min(0, d3.min(series, s => d3.min(s.values)) || 0);
  const y = d3.scaleLinear().domain(config.yDomain || [minv, maxv]).nice()
    .range([ctx.innerH, 0]);
  nelson.axes(ctx, x0, y, config);
  const color = nelson.colorScale(config, names);
  const tip = nelson.tip();
  const y0 = y(0);
  const dur = nelson.dur(config);
  const groups = ctx.g.selectAll("g.cat").data(cats).join("g").attr("class", "cat")
    .attr("transform", c => "translate(" + x0(c) + ",0)");
  groups.each(function (cat, ci) {
    const rects = d3.select(this).selectAll("rect")
      .data(series.map((s, si) => ({ name: names[si], si: si, value: +s.values[ci] })))
      .join("rect")
      .attr("x", d => x1(d.name))
      .attr("data-series", d => d.si)
      .attr("width", x1.bandwidth())
      .attr("fill", d => config.color || color(d.name))
      .on("mousemove", (ev, d) => tip.show(ev, (series.length > 1 ? d.name + " / " : "") + cat + ": " + d.value))
      .on("mouseleave", () => tip.hide())
      .on("click", (ev, d) => nelson.emit("pointClick", {
        category: cat, dataIndex: ci + 1, series: d.name,
        seriesIndex: d.si + 1, value: d.value
      }));
    if (dur > 0) {
      rects.attr("y", y0).attr("height", 0)
        .transition().duration(dur).delay(ci * 60)
        .attr("y", d => Math.min(y0, y(d.value)))
        .attr("height", d => Math.abs(y(d.value) - y0));
    } else {
      rects.attr("y", d => Math.min(y0, y(d.value)))
        .attr("height", d => Math.abs(y(d.value) - y0));
    }
  });
  if (series.length > 1 && config.legend !== false) {
    nelson.legend(ctx, names, color);
  }
  nelson.interact(ctx, x0);
}
