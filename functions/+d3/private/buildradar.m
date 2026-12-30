%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the d3 module for Nelson.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
% [data, config] = buildradar(pos)
% Normalize the factory positional arguments into the render data and config.
function [data, config] = buildradar(pos)
  config = baseconfig(560, 560);
  if numel(pos) < 2
    error('d3:radar', 'needs axis labels and values: d3.radar(axes, values).');
  end
  axes = pos{1};
  if isstring(axes); axes = cellstr(axes); end
  M = double(pos{2});
  if isvector(M); M = M(:).'; end
  nS = size(M, 1);
  if numel(pos) >= 3
    names = pos{3}; if isstring(names); names = cellstr(names); end
  else
    names = cell(1, nS); for k = 1:nS; names{k} = sprintf('Series %d', k); end
  end
  series = cell(1, nS);
  for k = 1:nS; series{k} = struct('name', names{k}, 'values', M(k, :)); end
  data = struct('axes', {axes(:).'}, 'series', {series});
end
%=============================================================================
