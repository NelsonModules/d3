%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the d3 module for Nelson.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
% [data, config] = builddonut(pos)
%   Normalize d3.donut arguments (same as d3.pie), then ask the pie template for
%   a hole by setting the inner radius ratio.
function [data, config] = builddonut(pos)
  [data, config] = buildpie(pos);
  config.donut = true;
  config.inner = 0.58;
end
%=============================================================================
