%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the d3 module for Nelson.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
% [data, config] = buildhierarchy(pos)
% Normalize the factory positional arguments into the render data and config.
function [data, config] = buildhierarchy(pos)
  config = baseconfig(680, 600);
  if isempty(pos) || ~isstruct(pos{1})
    error('d3:hierarchy', 'needs a hierarchy struct (name, children).');
  end
  data = pos{1};
end
%=============================================================================
