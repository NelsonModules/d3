// splom render template for the Nelson d3 toolbox.
(svg, data, config, d3, nelson) => {
  const W = +config.width || 640, H = +config.height || 640;
  if (config.title) { svg.append("text").attr("x", W / 2).attr("y", 18).attr("text-anchor", "middle").attr("font-size", 16).attr("font-weight", 600).attr("fill", "currentColor").text(config.title); }
  const top = config.title ? 26 : 4;
  const dims = data.dims, rows = data.rows, group = data.group, k = dims.length;
  const pad = 6, size = Math.min(W, H - top) / k;
  const sc = dims.map((d, j) => d3.scaleLinear().domain(d3.extent(rows, r => r[j])).nice().range([pad, size - pad]));
  const color = nelson.colorScale(config, [1, 2, 3, 4, 5]);
  const g = svg.append("g").attr("transform", "translate(0," + top + ")");
  for (let i = 0; i < k; i++) {
    for (let j = 0; j < k; j++) {
      const cell = g.append("g").attr("transform", "translate(" + (j * size) + "," + (i * size) + ")");
      cell.append("rect").attr("width", size).attr("height", size).attr("fill", "none").attr("stroke", "#ddd");
      if (i === j) {
        cell.append("text").attr("x", size / 2).attr("y", size / 2).attr("text-anchor", "middle").attr("dy", "0.32em")
          .attr("font-size", 12).attr("font-weight", 600).attr("fill", "currentColor").text(dims[j]);
      } else {
        cell.selectAll("circle").data(rows).join("circle")
          .attr("cx", r => sc[j](r[j])).attr("cy", r => size - sc[i](r[i])).attr("r", 2.2)
          .attr("fill", (r, ri) => color(group[ri])).attr("fill-opacity", 0.6);
      }
    }
  }
}
