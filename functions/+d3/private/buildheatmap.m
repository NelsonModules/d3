%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the d3 module for Nelson.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
% [data, config] = buildheatmap(pos)
%   Normalize d3.heatmap arguments. pos is {M} or {M, rows, cols}. M is a numeric
%   matrix; rows and cols are the axis labels (defaults 1..n). data holds the
%   matrix as an array of rows plus the labels; the heatmap template colors each
%   cell on a sequential scale.
function [data, config] = buildheatmap(pos)
  config = baseconfig(680, 460);
  config.grid = false;
  config.scheme = 'YlOrRd';
  if isempty(pos)
    error('d3:heatmap', 'd3.heatmap needs a matrix: d3.heatmap(M).');
  end
  M = double(pos{1});
  [nr, nc] = size(M);
  if numel(pos) >= 3
    rows = catlabels(pos{2}, nr);
    cols = catlabels(pos{3}, nc);
  else
    rows = catlabels([], nr);
    cols = catlabels([], nc);
  end
  mrows = cell(1, nr);
  for r = 1:nr
    mrows{r} = M(r, :);
  end
  data = struct('matrix', {mrows}, 'rows', {rows}, 'cols', {cols});
end
%=============================================================================
