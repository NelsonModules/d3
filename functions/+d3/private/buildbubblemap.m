%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the d3 module for Nelson.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
% [data, config] = buildbubblemap(pos)
% Normalize the factory positional arguments into the render data and config.
function [data, config] = buildbubblemap(pos)
  config = baseconfig(820, 440);
  if numel(pos) < 3
    error('d3:bubblemap', 'needs lon, lat and values.');
  end
  data = struct('lon', double(pos{1}(:)).', 'lat', double(pos{2}(:)).', 'values', double(pos{3}(:)).');
end
%=============================================================================
