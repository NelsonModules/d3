%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the d3 module for Nelson.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
% [data, config] = buildchord(pos)
%   Normalize d3.chord arguments. pos is {M} or {M, names}. M is a square matrix
%   of flows between groups. data holds the matrix (as an array of rows) and the
%   group names; the chord template draws arcs and ribbons.
function [data, config] = buildchord(pos)
  config = baseconfig(620, 560);
  if isempty(pos)
    error('d3:chord', 'd3.chord needs a square matrix: d3.chord(M).');
  end
  M = double(pos{1});
  if size(M, 1) ~= size(M, 2)
    error('d3:chord', 'd3.chord needs a square matrix.');
  end
  n = size(M, 1);
  if numel(pos) >= 2
    names = catlabels(pos{2}, n);
  else
    names = catlabels([], n);
  end
  mrows = cell(1, n);
  for r = 1:n
    mrows{r} = M(r, :);
  end
  data = struct('matrix', {mrows}, 'names', {names});
end
%=============================================================================
