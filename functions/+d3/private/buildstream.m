%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the d3 module for Nelson.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
% [data, config] = buildstream(pos)
% Normalize the factory positional arguments into the render data and config.
function [data, config] = buildstream(pos)
  config = baseconfig(760, 440);
  if isempty(pos)
    error('d3:stream', 'needs Y (one series per column).');
  end
  if numel(pos) == 1; Y = pos{1}; else; Y = pos{2}; end
  if isvector(Y); Y = Y(:); end
  k = size(Y, 2);
  layers = cell(1, k); names = cell(1, k);
  for i = 1:k; layers{i} = double(Y(:, i)).'; names{i} = sprintf('Series %d', i); end
  data = struct('names', {names}, 'layers', {layers}, 'T', size(Y, 1));
end
%=============================================================================
