%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the d3 module for Nelson.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
% The factory wrappers are generated from the family registry by
% d3.buildfactories at build time. This checks that the committed wrappers are
% in sync with the registry and that the generator is deterministic.
moddir = modulepath('d3');
list = {'bar', 'line', 'area', 'scatter', 'pie', 'donut', 'histogram', ...
  'heatmap', 'force', 'tree', 'treemap', 'chord', 'sankey', 'choropleth', ...
  'contour', 'boxplot', 'violin', 'sunburst', 'icicle', 'pack', 'dendrogram', ...
  'streamgraph', 'radialbar', 'lollipop', 'bubble', 'candlestick', 'beeswarm', ...
  'density', 'slope', 'parallel', 'calendar', 'horizon', 'marimekko', ...
  'arcdiagram', 'edgebundling', 'pyramid', 'hexbin', 'wordcloud', ...
  'spikemap', 'bubblemap', 'splom', 'bump', 'gauge', 'radar', ...
  'waffle', 'timeline'};
%=============================================================================
% 1. Every family has a committed public wrapper that calls makechart.
for k = 1:numel(list)
  name = list{k};
  f = [moddir, '/functions/+d3/', name, '.m'];
  assert_istrue(isfile(f));
  src = fileread(f);
  assert_istrue(~isempty(strfind(src, ['makechart(''', name, ''''])));
  assert_istrue(~isempty(strfind(src, ['function c = ', name, '('])));
end
%=============================================================================
% 2. Regenerating into a fresh directory reproduces the committed wrappers byte
%    for byte: the generator is deterministic and the tree is in sync.
tmp = [tempdir(), '/d3_gen_test_', sprintf('%d', int32(rand() * 1e6))];
mkdir(tmp);
mkdir([tmp, '/functions']);
mkdir([tmp, '/functions/+d3']);
d3.buildfactories(tmp);
for k = 1:numel(list)
  name = list{k};
  gen = strrep(fileread([tmp, '/functions/+d3/', name, '.m']), sprintf('\r\n'), sprintf('\n'));
  committed = strrep(fileread([moddir, '/functions/+d3/', name, '.m']), sprintf('\r\n'), sprintf('\n'));
  assert_isequal(gen, committed);
end
rmdir(tmp, 's');
%=============================================================================
