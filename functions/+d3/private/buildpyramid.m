%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the d3 module for Nelson.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
% [data, config] = buildpyramid(pos)
% Normalize the factory positional arguments into the render data and config.
function [data, config] = buildpyramid(pos)
  config = baseconfig(680, 480);
  if numel(pos) < 3
    error('d3:pyramid', 'needs ages, male and female.');
  end
  ages = pos{1};
  if isstring(ages); ages = cellstr(ages); end
  data = struct('ages', {ages(:).'}, 'male', double(pos{2}(:)).', 'female', double(pos{3}(:)).');
end
%=============================================================================
