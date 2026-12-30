// Violin plot render template for the Nelson d3 toolbox.
// data = { ymin, ymax, grid: [...], groups: [ { name, d: [...] }, ... ] }.
// The kernel density of each group is computed in Nelson over the shared grid;
// the template only draws the mirrored density area.
(svg, data, config, d3, nelson) => {
  const ctx = nelson.frame(svg, config);
  const groups = data.groups;
  const names = groups.map(g => g.name);
  const grid = data.grid;
  const y = d3.scaleLinear().domain([data.ymin, data.ymax]).nice().range([ctx.innerH, 0]);
  const x = d3.scaleBand().domain(names).range([0, ctx.innerW]).padding(0.25);
  nelson.axes(ctx, x, y, config);
  const color = nelson.colorScale(config, names);
  const maxD = d3.max(groups, g => d3.max(g.d)) || 1;
  const w = d3.scaleLinear().domain([0, maxD]).range([0, x.bandwidth() / 2]);
  const tip = nelson.tip();
  groups.forEach((g, gi) => {
    const cx = x(names[gi]) + x.bandwidth() / 2;
    const pts = grid.map((t, j) => [t, g.d[j]]);
    const area = d3.area().y(d => y(d[0])).x0(d => cx - w(d[1])).x1(d => cx + w(d[1])).curve(d3.curveCatmullRom);
    ctx.g.append("path").attr("d", area(pts)).attr("fill", color(names[gi])).attr("fill-opacity", 0.8).attr("stroke", "#555")
      .on("mousemove", ev => tip.show(ev, names[gi])).on("mouseleave", () => tip.hide());
  });
}
