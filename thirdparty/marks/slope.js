// slope render template for the Nelson d3 toolbox (generated from the gallery example).
(svg, data, config, d3, nelson) => {
  const ctx = nelson.frame(svg, config);
  const names = data.names, L = data.left, Rr = data.right;
  const all = L.concat(Rr);
  const y = d3.scaleLinear().domain([d3.min(all), d3.max(all)]).nice().range([ctx.innerH, 0]);
  const xL = ctx.innerW * 0.25, xR = ctx.innerW * 0.75;
  const color = nelson.colorScale(config, names);
  const tip = nelson.tip();
  names.forEach((nm, i) => {
    ctx.g.append("line").attr("x1", xL).attr("y1", y(L[i])).attr("x2", xR).attr("y2", y(Rr[i])).attr("stroke", color(nm)).attr("stroke-width", 2)
      .on("mousemove", ev => tip.show(ev, nm + ": " + L[i] + " -> " + Rr[i])).on("mouseleave", () => tip.hide());
    ctx.g.append("circle").attr("cx", xL).attr("cy", y(L[i])).attr("r", 4).attr("fill", color(nm));
    ctx.g.append("circle").attr("cx", xR).attr("cy", y(Rr[i])).attr("r", 4).attr("fill", color(nm));
    ctx.g.append("text").attr("x", xL - 8).attr("y", y(L[i])).attr("dy","0.32em").attr("text-anchor","end").attr("font-size",11).attr("fill","currentColor").text(nm);
  });
  ctx.g.append("text").attr("x", xL).attr("y", -6).attr("text-anchor","middle").attr("font-size",12).attr("fill","currentColor").text("2023");
  ctx.g.append("text").attr("x", xR).attr("y", -6).attr("text-anchor","middle").attr("font-size",12).attr("fill","currentColor").text("2024");
}
