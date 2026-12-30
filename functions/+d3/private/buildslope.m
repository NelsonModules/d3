%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the d3 module for Nelson.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
% [data, config] = buildslope(pos)
% Normalize the factory positional arguments into the render data and config.
function [data, config] = buildslope(pos)
  config = baseconfig(680, 460);
  if numel(pos) < 3
    error('d3:slope', 'needs names, left and right values.');
  end
  left = double(pos{2}(:)).'; right = double(pos{3}(:)).';
  names = catlabels(pos{1}, numel(left));
  data = struct('names', {names}, 'left', left, 'right', right);
end
%=============================================================================
