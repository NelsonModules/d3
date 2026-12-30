%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the d3 module for Nelson.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
% [data, config] = buildcalendar(pos)
% Normalize the factory positional arguments into the render data and config.
function [data, config] = buildcalendar(pos)
  config = baseconfig(820, 180);
  if isempty(pos)
    error('d3:calendar', 'needs a vector of daily values.');
  end
  vals = double(pos{1}(:)).';
  if numel(pos) >= 2; year = double(pos{2}); else; year = 2024; end
  data = struct('year', year, 'values', vals);
end
%=============================================================================
