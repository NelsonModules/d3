%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the d3 module for Nelson.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
% Every factory builds a d3.chart with a render function and a page that inlines
% the library. One representative call per family.
calls = {};
calls{end + 1} = d3.bar({'a', 'b', 'c'}, [1 2 3]);
calls{end + 1} = d3.line(1:5, [2 4 3 5 4]);
calls{end + 1} = d3.area(1:5, [2 4 3 5 4]);
calls{end + 1} = d3.scatter([1 2 3], [3 1 2]);
calls{end + 1} = d3.pie({'a', 'b'}, [3 7]);
calls{end + 1} = d3.donut({'a', 'b'}, [3 7]);
calls{end + 1} = d3.histogram([1 2 2 3 3 3 4 4 5]);
calls{end + 1} = d3.heatmap(magic(4));
calls{end + 1} = d3.force({'a', 'b', 'c'}, [1 2 1; 2 3 1]);
calls{end + 1} = d3.tree(struct('name', 'r', 'children', {{struct('name', 'a')}}));
calls{end + 1} = d3.treemap(struct('name', 'r', 'children', {{struct('name', 'a', 'value', 1)}}));
calls{end + 1} = d3.chord([1 2; 3 4], {'x', 'y'});
calls{end + 1} = d3.sankey({'a', 'b', 'c'}, [1 2 5; 2 3 3]);
calls{end + 1} = d3.choropleth({'France', 'Brazil'}, [1 2]);
calls{end + 1} = d3.contour(magic(6));
for k = 1:numel(calls)
  c = calls{k};
  assert_isequal(class(c), 'd3.chart');
  assert_istrue(~isempty(c.Render));
  h = c.html();
  assert_istrue(length(h) > 200000);               % the library is inlined
  assert_istrue(~isempty(strfind(h, '@js:')));      % the render is carried
  assert_istrue(~isempty(strfind(h, '_draw')));     % the runtime is present
end
%=============================================================================
% The sankey page carries the add-on, the choropleth page carries the world map.
assert_istrue(~isempty(strfind(d3.sankey({'a', 'b'}, [1 2 1]).html(), 'sankeyLinkHorizontal')));
assert_istrue(~isempty(strfind(d3.choropleth({'France'}, [1]).html(), '__nlsWorld')));
%=============================================================================
% The promoted gallery factories also build a chart with a render and a page.
root = struct('name', 'r', 'children', {{struct('name', 'a', 'value', 2), struct('name', 'b', 'value', 3)}});
gallery = {};
gallery{end + 1} = d3.boxplot({[1 2 3 4], [2 3 4 5]}, {'a', 'b'});
gallery{end + 1} = d3.violin({[1 2 3 4 5], [2 3 4 5 6]});
gallery{end + 1} = d3.sunburst(root);
gallery{end + 1} = d3.icicle(root);
gallery{end + 1} = d3.pack(root);
gallery{end + 1} = d3.dendrogram(root);
gallery{end + 1} = d3.streamgraph([1 2; 2 3; 3 1]);
gallery{end + 1} = d3.radialbar({'a', 'b', 'c'}, [3 5 4]);
gallery{end + 1} = d3.lollipop({'a', 'b'}, [3 7]);
gallery{end + 1} = d3.bubble({'a', 'b', 'c'}, [10 6 3]);
gallery{end + 1} = d3.candlestick([10 12 9 11; 11 13 10 10]);
gallery{end + 1} = d3.beeswarm([1 2 3 4 5 6]);
gallery{end + 1} = d3.density([1 2 3 4], [2 1 3 2]);
gallery{end + 1} = d3.slope({'a', 'b'}, [1 2], [2 1]);
gallery{end + 1} = d3.parallel([1 2 3; 4 5 6], {'x', 'y', 'z'});
gallery{end + 1} = d3.calendar(rand(1, 366), 2024);
gallery{end + 1} = d3.horizon(sin(1:50));
gallery{end + 1} = d3.marimekko([2 1; 3 4], {'a', 'b'}, {'x', 'y'});
gallery{end + 1} = d3.arcdiagram({'a', 'b', 'c'}, [1 2; 2 3]);
gallery{end + 1} = d3.edgebundling(root, {{'a', 'b'}});
for k = 1:numel(gallery)
  c = gallery{k};
  assert_isequal(class(c), 'd3.chart');
  assert_istrue(~isempty(c.Render));
  assert_istrue(length(c.html()) > 200000);
end
%=============================================================================
% A matrix makes grouped bar series; labels are kept.
c = d3.bar({'a', 'b'}, [1 2; 3 4]);
d = c.data();
assert_isequal(numel(d.series), 2);
assert_isequal(d.categories, {'a', 'b'});
assert_isequal(d.series{1}.values, [1 3]);
%=============================================================================
