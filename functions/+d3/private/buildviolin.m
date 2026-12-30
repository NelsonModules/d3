%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the d3 module for Nelson.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
% [data, config] = buildviolin(pos)
%   Normalize d3.violin arguments. The kernel density estimate of each group is
%   computed here in Nelson over a shared grid, so the template only draws the
%   density curves. pos{1} is a cell of sample vectors or a matrix (one column
%   per group); pos{2} is optional labels.
function [data, config] = buildviolin(pos)
  config = baseconfig(700, 460);
  config.grid = true;
  [vectors, names] = asgroups(pos);
  allv = [vectors{:}];
  ymin = min(allv);
  ymax = max(allv);
  grid = linspace(ymin, ymax, 48);
  bw = 0.6;
  k = numel(vectors);
  groups = cell(1, k);
  for i = 1:k
    v = vectors{i};
    d = zeros(1, numel(grid));
    for j = 1:numel(grid)
      u = (grid(j) - v) / bw;
      d(j) = mean(exp(-0.5 * u .^ 2)) / (bw * sqrt(2 * pi));
    end
    groups{i} = struct('name', names{i}, 'd', d);
  end
  data = struct('ymin', ymin, 'ymax', ymax, 'grid', grid, 'groups', {groups});
end
%=============================================================================
