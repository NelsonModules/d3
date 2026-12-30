%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the d3 module for Nelson.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
% [data, config] = buildbump(pos)
%   Normalize d3.bump arguments. The rank of each series within each period is
%   computed here in Nelson (highest value is rank 1), so the template only draws
%   the rank lines. pos{1} is a series-by-period value matrix, pos{2} the series
%   names, pos{3} the optional period labels.
function [data, config] = buildbump(pos)
  config = baseconfig(760, 460);
  if numel(pos) < 2
    error('d3:bump', 'needs a series-by-period matrix and series names.');
  end
  M = double(pos{1}); names = pos{2};
  if isstring(names); names = cellstr(names); end
  nS = size(M, 1); nP = size(M, 2);
  if numel(pos) >= 3
    periods = pos{3};
    if isstring(periods); periods = cellstr(periods); end
    if isnumeric(periods); periods = catlabels(periods, nP); end
  else
    periods = catlabels([], nP);
  end
  rankmat = zeros(nS, nP);
  for p = 1:nP
    [~, order] = sort(M(:, p), 'descend');
    for r = 1:nS
      rankmat(order(r), p) = r;
    end
  end
  ranks = cell(1, nS);
  for k = 1:nS
    ranks{k} = rankmat(k, :);
  end
  data = struct('names', {names(:).'}, 'periods', {periods(:).'}, 'ranks', {ranks});
end
%=============================================================================
