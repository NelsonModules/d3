%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the d3 module for Nelson.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
% [data, config] = buildbubble(pos)
% Normalize the factory positional arguments into the render data and config.
function [data, config] = buildbubble(pos)
  config = baseconfig(640, 520);
  if numel(pos) < 2
    error('d3:bubble', 'needs labels and values.');
  end
  values = double(pos{2}(:)).';
  names = catlabels(pos{1}, numel(values));
  items = cell(1, numel(values));
  for k = 1:numel(values); items{k} = struct('name', names{k}, 'value', values(k)); end
  data = struct('children', {items});
end
%=============================================================================
