%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the d3 module for Nelson.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
% [data, config] = buildedgebundling(pos)
% Normalize the factory positional arguments into the render data and config.
function [data, config] = buildedgebundling(pos)
  config = baseconfig(640, 640);
  if numel(pos) < 2 || ~isstruct(pos{1})
    error('d3:edgebundling', 'needs a hierarchy struct and a cell of name pairs.');
  end
  data = struct('tree', pos{1}, 'links', {pos{2}});
end
%=============================================================================
