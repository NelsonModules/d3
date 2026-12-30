%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the d3 module for Nelson.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
% [data, config] = buildmarimekko(pos)
% Normalize the factory positional arguments into the render data and config.
function [data, config] = buildmarimekko(pos)
  config = baseconfig(720, 460);
  if isempty(pos)
    error('d3:marimekko', 'needs a matrix (rows are segments, columns are categories).');
  end
  M = double(pos{1}); nc = size(M, 2);
  if numel(pos) >= 2; rows = catlabels(pos{2}, size(M, 1)); else; rows = catlabels([], size(M, 1)); end
  if numel(pos) >= 3; cols = catlabels(pos{3}, nc); else; cols = catlabels([], nc); end
  mat = cell(1, nc); for c = 1:nc; mat{c} = M(:, c).'; end
  data = struct('cols', {cols}, 'rows', {rows}, 'matrix', {mat});
end
%=============================================================================
