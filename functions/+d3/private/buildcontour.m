%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the d3 module for Nelson.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
% [data, config] = buildcontour(pos)
%   Normalize d3.contour arguments. pos is {M}, a matrix of field values. data
%   holds the values in row-major order plus the grid width and height; the
%   contour template builds iso-bands with d3.contours.
function [data, config] = buildcontour(pos)
  config = baseconfig(640, 520);
  config.scheme = 'Viridis';
  config.thresholds = 12;
  if isempty(pos)
    error('d3:contour', 'd3.contour needs a matrix: d3.contour(M).');
  end
  M = double(pos{1});
  [nr, nc] = size(M);
  Mt = M.';
  data = struct('values', {Mt(:).'}, 'w', nc, 'h', nr);
end
%=============================================================================
