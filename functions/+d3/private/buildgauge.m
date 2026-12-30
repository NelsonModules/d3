%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the d3 module for Nelson.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
% [data, config] = buildgauge(pos)
% Normalize the factory positional arguments into the render data and config.
function [data, config] = buildgauge(pos)
  config = baseconfig(420, 300);
  if isempty(pos)
    error('d3:gauge', 'needs a value: d3.gauge(value) or d3.gauge(value, max).');
  end
  value = double(pos{1});
  if numel(pos) >= 3
    vmin = double(pos{2}); vmax = double(pos{3});
  elseif numel(pos) >= 2
    vmin = 0; vmax = double(pos{2});
  else
    vmin = 0; vmax = 100;
  end
  data = struct('value', value, 'min', vmin, 'max', vmax);
end
%=============================================================================
