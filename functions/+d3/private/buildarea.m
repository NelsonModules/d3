%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the d3 module for Nelson.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
% [data, config] = buildarea(pos)
%   Normalize d3.area arguments. Same shape as buildline (x and one y array per
%   series); the area template fills under each line and stacks several series.
function [data, config] = buildarea(pos)
  [data, config] = buildline(pos);
  config.fill = true;
end
%=============================================================================
