// wordcloud render template for the Nelson d3 toolbox.
(svg, data, config, d3, nelson) => {
  const W = +config.width || 640, H = +config.height || 420;
  if (config.title) { svg.append("text").attr("x", W / 2).attr("y", 18).attr("text-anchor", "middle").attr("font-size", 16).attr("font-weight", 600).attr("fill", "currentColor").text(config.title); }
  const top = config.title ? 28 : 0;
  if (typeof d3.layout === "undefined" || typeof d3.layout.cloud !== "function") { svg.append("text").attr("x", 10).attr("y", 30).attr("fill", "currentColor").text("d3-cloud add-on not loaded."); return; }
  const g = svg.append("g").attr("transform", "translate(" + (W / 2) + "," + (top + (H - top) / 2) + ")");
  const words = data || [];
  const color = nelson.colorScale(config, words.map(d => d.text));
  const ss = d3.scaleSqrt().domain(d3.extent(words, d => d.size)).range([14, 68]);
  const layout = d3.layout.cloud().size([W, H - top])
    .words(words.map(d => ({ text: d.text, size: ss(d.size) }))).padding(3)
    .rotate(() => (Math.random() < 0.5 ? 0 : 90)).font("sans-serif").fontSize(d => d.size).on("end", draw);
  layout.start();
  function draw(ws) {
    g.selectAll("text").data(ws).join("text").attr("font-family", "sans-serif")
      .attr("font-size", d => d.size + "px").attr("fill", d => color(d.text)).attr("text-anchor", "middle")
      .attr("transform", d => "translate(" + d.x + "," + d.y + ") rotate(" + d.rotate + ")").text(d => d.text);
  }
}
