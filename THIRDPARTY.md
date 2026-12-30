# Third-party components

This module bundles the following third-party software, under `thirdparty/`, so
that charts render offline with no network access. Each component keeps its own
license, stored next to the bundled file.

## D3 (core)

- Version: 7.9.0 - https://d3js.org - ISC
- Bundled: `thirdparty/d3.min.js`
- License: `thirdparty/LICENSE.d3.txt`

The D3 core bundle provides the modules the factories use: d3-selection,
d3-scale, d3-shape, d3-axis, d3-array, d3-force, d3-hierarchy, d3-chord, d3-geo
and d3-contour. The module can also load D3 from a CDN (see the `Library` option).

## Add-ons

Each is loaded after the core library, only when its factory asks for it.

- File: `thirdparty/plugins/d3-sankey.min.js`
- Package: d3-sankey 0.12.3 - ISC
- License: `thirdparty/plugins/LICENSE.d3-sankey.txt`
- Powers `d3.sankey` (library source 'sankey').

- File: `thirdparty/plugins/d3-hexbin.min.js`
- Package: d3-hexbin 0.2.2 - ISC
- License: `thirdparty/plugins/LICENSE.d3-hexbin.txt`
- Powers `d3.hexbin` (library source 'hexbin').

- File: `thirdparty/plugins/d3-cloud.min.js`
- Package: d3-cloud 1.2.7 - BSD-3-Clause
- License: `thirdparty/plugins/LICENSE.d3-cloud.txt`
- Powers `d3.wordcloud` (library source 'wordcloud').

## World map data

- File: `thirdparty/maps/world.json` (GeoJSON)
- Used by `d3.choropleth` so world maps render offline (library source
  'worldmap', exposed on the page as `window.__nlsWorld`).
- License / provenance: see `thirdparty/maps/LICENSE.world.md`.

## Render templates and page runtime

The files under `thirdparty/marks/` (`_runtime.js` and one `<family>.js` per
chart family) are part of this module, not third-party code. They are authored
D3 JavaScript, inlined into every rendered page.
