%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the d3 module for Nelson.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
% [data, config] = buildbar(pos)
%   Normalize the positional arguments of d3.bar into the render data and config.
%   pos is {values} or {labels, Y}. Y is a vector (one series) or a matrix (one
%   series per column, rows aligned with the labels). data is a struct with the
%   categories and one entry per series; the bar template draws it.
function [data, config] = buildbar(pos)
  config = baseconfig(700, 420);
  config.grid = true;
  if isempty(pos)
    error('d3:bar', 'd3.bar needs values: d3.bar(values) or d3.bar(labels, values).');
  elseif numel(pos) == 1
    Y = pos{1};
    labels = [];
  else
    labels = pos{1};
    Y = pos{2};
  end
  if isvector(Y)
    Y = Y(:);
  end
  n = size(Y, 1);
  categories = catlabels(labels, n);
  series = cell(1, size(Y, 2));
  for j = 1:size(Y, 2)
    series{j} = struct('name', sprintf('Series %d', j), ...
      'values', double(Y(:, j)).');
  end
  data = struct('categories', {categories}, 'series', {series});
end
%=============================================================================
