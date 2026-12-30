# d3

Data-driven D3.js visualizations for Nelson.

This module is a D3.js binding for Nelson built in the spirit of D3. Factories
generate idiomatic D3 render functions (scales, axes, shapes, layouts, the data
join) under the hood, and you write only Nelson. Charts render live in the
WebView/WebAssembly desktop, open in the Qt HTML viewer or the system browser
elsewhere, and export to self-contained HTML, SVG or PNG. Rendering is offline by
default: the D3 library is bundled and inlined, with no network access.

## Install

With the Nelson module manager:

```
nmm('install', 'd3')
```

or load a local clone:

```
run('/path/to/d3/loader.m')
```

## Quick start

```
d3.bar({'Q1', 'Q2', 'Q3', 'Q4'}, [12 19 7 15]).title('Revenue').show();
```

Every setter returns the chart, so calls chain. You can also write them as
separate statements.

```
x = 0:0.2:2*pi;
c = d3.line(x, [sin(x).', cos(x).'], 'Names', {'sin', 'cos'});
c.title('Trigonometry');
c.xlabel('x');
c.show();
```

## Factories

One factory per chart family. Each takes Nelson data and returns a chart.

```
d3.bar          bar chart (grouped when the data is a matrix)
d3.line         line chart over a numeric x axis
d3.area         area chart, single or stacked
d3.scatter      scatter plot, with optional size and color channels
d3.pie          pie chart
d3.donut        donut chart (a pie with a hole)
d3.histogram    histogram, binned by D3
d3.heatmap      heatmap of a matrix
d3.force        force-directed node-link graph
d3.tree         node-link tree from a hierarchy
d3.treemap      treemap of a hierarchy by value
d3.chord        chord diagram of a relationship matrix
d3.sankey       Sankey flow diagram
d3.choropleth   world choropleth map (bundled GeoJSON)
d3.contour      contour plot of a matrix field
```

Options after the data are plain Nelson Name/Value pairs, routed to the chart
methods: 'Title', 'Color', 'Width', 'Height', 'Names', 'Xlabel', 'Ylabel',
'ScaleX', 'Grid', 'Legend' and more.

## Refining a chart

The chart methods use the vocabulary of D3, not an option tree.

```
title, xlabel, ylabel       labels
size, margin                layout (the D3 margin convention)
scaleX, scaleY              scale type: linear, band, log, time, point, ...
domainX, domainY            fixed scale domains
x, y, series, label         channel accessors (a field name or a column index)
color, colors               a named palette, a single color, or a list
grid, legend                toggles
theme                       'light' (default) or 'dark'
```

Channels address fields of struct-array data by name, so no JavaScript is needed:

```
T = struct('gdp', {1 2 4 8}, 'life', {60 70 76 81});
d3.scatter(T, 'x', 'gdp', 'y', 'life').show();
```

## The render-function escape hatch

The factories cover the common families. For anything else, supply the data and a
D3 render function yourself. This is the advanced door; the common case does not
need it.

```
fn = ['(svg, data, config, d3, nelson) => {', ...
      '  const c = nelson.frame(svg, config);', ...
      '  const x = d3.scaleLinear().domain([0, data.length-1]).range([0, c.innerW]);', ...
      '  const y = d3.scaleLinear().domain([0, d3.max(data)]).nice().range([c.innerH, 0]);', ...
      '  nelson.axes(c, x, y, config);', ...
      '  c.g.append("path").attr("fill", "none").attr("stroke", "#5470c6")', ...
      '   .attr("stroke-width", 2).attr("d", d3.line().x((d,i)=>x(i)).y(d=>y(d))(data));', ...
      '}'];
d3.render([3 1 4 1 5 9 2 6], fn).title('Custom').show();
```

The render function receives a D3 selection of the page <svg>, the data, the
config, the d3 library and a nelson helper object (frame, axes, acc, colorScale,
tip, legend, emit). d3.fn(code) marks a JavaScript accessor for the advanced cases.

## Display and export

```
show                  display live (WebView), the Qt viewer, or the browser
update / close        refresh or close the live display
html / save           a self-contained HTML document (string / file)
saveImage / copyImage save or copy a PNG (live WebView display)
json                  the data and config as JSON
```

Live interaction (onClick, onHover) needs the WebView / WebAssembly display, where
a render function can emit events back to Nelson.

## How it is built

The factories are generated at build time from a single registry
(functions/+d3/private/families.m) by d3.buildfactories. Adding a family is one
registry entry, one argument normalizer and one D3 render template under
thirdparty/marks/. The render templates are authored D3; the Nelson surface is
generated and uniform.

## License

LGPL-3.0-or-later. Bundled third-party components keep their own licenses; see
THIRDPARTY.md.
