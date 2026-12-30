// marimekko render template for the Nelson d3 toolbox (generated from the gallery example).
(svg, data, config, d3, nelson) => {
  const ctx = nelson.frame(svg, config);
  const cols = data.cols, rows = data.rows, M = data.matrix;
  const colTot = M.map(c => d3.sum(c));
  const grand = d3.sum(colTot);
  const color = nelson.colorScale(config, rows);
  const tip = nelson.tip();
  let xoff = 0;
  M.forEach((col, ci) => {
    const cw = colTot[ci] / grand * ctx.innerW;
    let yoff = 0;
    col.forEach((v, ri) => {
      const ch = v / colTot[ci] * ctx.innerH;
      ctx.g.append("rect").attr("x", xoff).attr("y", yoff).attr("width", Math.max(0, cw - 1)).attr("height", Math.max(0, ch - 1))
        .attr("fill", color(rows[ri])).on("mousemove", ev => tip.show(ev, cols[ci] + " / " + rows[ri] + ": " + v)).on("mouseleave", () => tip.hide());
      yoff += ch;
    });
    ctx.g.append("text").attr("x", xoff + cw/2).attr("y", ctx.innerH + 16).attr("text-anchor","middle").attr("font-size",11).attr("fill","currentColor").text(cols[ci]);
    xoff += cw;
  });
  nelson.legend(ctx, rows, color);
}
