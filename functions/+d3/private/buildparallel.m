%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the d3 module for Nelson.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
% [data, config] = buildparallel(pos)
% Normalize the factory positional arguments into the render data and config.
function [data, config] = buildparallel(pos)
  config = baseconfig(760, 460);
  if numel(pos) < 2
    error('d3:parallel', 'needs a matrix and dimension names.');
  end
  M = double(pos{1}); dims = pos{2};
  if isstring(dims); dims = cellstr(dims); end
  R = size(M, 1);
  rows = cell(1, R); for k = 1:R; rows{k} = M(k, :); end
  if numel(pos) >= 3; grp = double(pos{3}(:)).'; else; grp = ones(1, R); end
  data = struct('dims', {dims(:).'}, 'rows', {rows}, 'group', grp);
end
%=============================================================================
