%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the d3 module for Nelson.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
% [data, config] = buildhorizon(pos)
% Normalize the factory positional arguments into the render data and config.
function [data, config] = buildhorizon(pos)
  config = baseconfig(760, 160);
  if isempty(pos)
    error('d3:horizon', 'needs a vector of values.');
  end
  data = struct('values', double(pos{1}(:)).');
end
%=============================================================================
