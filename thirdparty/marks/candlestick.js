// candlestick render template for the Nelson d3 toolbox (generated from the gallery example).
(svg, data, config, d3, nelson) => {
  const ctx = nelson.frame(svg, config);
  const L = data.labels, o = data.o, h = data.h, l = data.l, c = data.c;
  const x = d3.scaleBand().domain(L).range([0, ctx.innerW]).padding(0.3);
  const y = d3.scaleLinear().domain([d3.min(l), d3.max(h)]).nice().range([ctx.innerH, 0]);
  nelson.axes(ctx, x, y, config);
  const tip = nelson.tip();
  const bw = x.bandwidth(), cx = d => x(d) + bw/2;
  const up = "#3ba272", down = "#ee6666";
  ctx.g.selectAll("line.wick").data(L).join("line").attr("class","wick")
    .attr("x1", cx).attr("x2", cx).attr("y1", (d,i) => y(h[i])).attr("y2", (d,i) => y(l[i]))
    .attr("stroke", (d,i) => c[i] >= o[i] ? up : down);
  ctx.g.selectAll("rect").data(L).join("rect").attr("x", d => x(d)).attr("width", bw)
    .attr("y", (d,i) => y(Math.max(o[i], c[i]))).attr("height", (d,i) => Math.max(1, Math.abs(y(o[i]) - y(c[i]))))
    .attr("fill", (d,i) => c[i] >= o[i] ? up : down)
    .on("mousemove", (ev,d,i) => tip.show(ev, "O" + o[L.indexOf(d)].toFixed(1) + " C" + c[L.indexOf(d)].toFixed(1))).on("mouseleave", () => tip.hide());
}
