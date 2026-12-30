// horizon render template for the Nelson d3 toolbox (generated from the gallery example).
(svg, data, config, d3, nelson) => {
  const W = +config.width || 760, H = +config.height || 160;
  if (config.title) { svg.append("text").attr("x", W/2).attr("y", 16).attr("text-anchor","middle").attr("font-size",15).attr("font-weight",600).attr("fill","currentColor").text(config.title); }
  const top = config.title ? 26 : 6, bands = 4;
  const vals = data.values, N = vals.length;
  const x = d3.scaleLinear().domain([0, N-1]).range([0, W]);
  const maxAbs = d3.max(vals, v => Math.abs(v));
  const bandH = H - top - 6;
  const y = d3.scaleLinear().domain([0, maxAbs / bands]).range([bandH, 0]);
  const pos = d3.scaleSequential(d3.interpolateBlues).domain([-1, bands]);
  const neg = d3.scaleSequential(d3.interpolateReds).domain([-1, bands]);
  const clipId = "hz" + Math.floor(Math.random()*1e9);
  svg.append("clipPath").attr("id", clipId).append("rect").attr("x",0).attr("y",0).attr("width",W).attr("height",bandH);
  const g = svg.append("g").attr("transform", "translate(0," + top + ")").attr("clip-path", "url(#" + clipId + ")");
  for (let b = 0; b < bands; b++) {
    const up = d3.area().x((d,i) => x(i)).y0(bandH).y1(d => y(Math.max(0, d - b*maxAbs/bands)));
    g.append("path").attr("d", up(vals)).attr("fill", pos(b)).attr("fill-opacity", 0.85);
  }
  for (let b = 0; b < bands; b++) {
    const dn = d3.area().x((d,i) => x(i)).y0(bandH).y1(d => y(Math.max(0, (-d) - b*maxAbs/bands)));
    g.append("path").attr("d", dn(vals)).attr("fill", neg(b)).attr("fill-opacity", 0.85);
  }
}
