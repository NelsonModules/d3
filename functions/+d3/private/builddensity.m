%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the d3 module for Nelson.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
% [data, config] = builddensity(pos)
% Normalize the factory positional arguments into the render data and config.
function [data, config] = builddensity(pos)
  config = baseconfig(680, 500);
  config.grid = true;
  if numel(pos) < 2
    error('d3:density', 'needs x and y.');
  end
  data = struct('x', double(pos{1}(:)).', 'y', double(pos{2}(:)).');
end
%=============================================================================
