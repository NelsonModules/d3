%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the d3 module for Nelson.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
% [data, config] = buildcandlestick(pos)
% Normalize the factory positional arguments into the render data and config.
function [data, config] = buildcandlestick(pos)
  config = baseconfig(760, 440);
  config.grid = true;
  if isempty(pos)
    error('d3:candlestick', 'needs an N-by-4 matrix [open high low close].');
  end
  M = double(pos{1}); n = size(M, 1);
  if numel(pos) >= 2; labels = catlabels(pos{2}, n); else; labels = catlabels([], n); end
  data = struct('labels', {labels}, 'o', M(:, 1).', 'h', M(:, 2).', 'l', M(:, 3).', 'c', M(:, 4).');
end
%=============================================================================
