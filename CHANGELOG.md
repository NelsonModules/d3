# Changelog

All notable changes to the `d3` module are documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

## [1.0.0] - 2026-11-19

### Added

- Initial release: a D3.js binding for Nelson.
- Fifteen chart factories: bar, line, area, scatter, pie, donut, histogram,
  heatmap, force, tree, treemap, chord, sankey, choropleth and contour.
- The d3.chart object with fluent methods in the vocabulary of D3 (size, margin,
  scaleX/scaleY, channel accessors, color, title, show/save/export).
- A render-function escape hatch (d3.render) and d3.fn for advanced accessors.
- Offline rendering: D3 7.9.0, the d3-sankey add-on and a world GeoJSON are
  bundled and inlined. Multi-target display (WebView live, Qt viewer, browser)
  and HTML/SVG/PNG export, reusing the echarts display infrastructure.
- Factories generated at build from a family registry by d3.buildfactories.
- Forty-six chart factories in all, including the D3 gallery (boxplot, violin,
  sunburst, icicle, circle packing, dendrogram, streamgraph, radial bar,
  lollipop, bubble, candlestick, beeswarm, density, slope, parallel, calendar,
  horizon, marimekko, arc diagram, edge bundling, hexbin, word cloud, spike and
  bubble maps, scatterplot matrix, bump, gauge, radar, waffle, timeline) and a
  population pyramid.
- Interactive dashboards: embed a chart in a uifigure next to uicontrol widgets
  (show with 'Parent'/'Position'/'Layout'), component() and figure() accessors,
  zoom/pan (zoom), x-range brush (onBrush), clickable legend (legendToggle) and
  a cross-fade on live updates (transition).
- Data integration: a Nelson table is accepted as data, and a datetime x axis
  uses a time scale.
- saveSVG exports the chart's native SVG; help previews ship as SVG (lighter).
- Statistics (box-plot quartiles, violin/ridgeline kernel density, bump ranks)
  computed in Nelson rather than in the page.
- Bilingual help (en/fr) with a getting-started overview, per-function previews,
  examples and a test suite.
