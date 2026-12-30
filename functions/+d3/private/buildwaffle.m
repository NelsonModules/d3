%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the d3 module for Nelson.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
% [data, config] = buildwaffle(pos)
% Normalize the factory positional arguments into the render data and config.
function [data, config] = buildwaffle(pos)
  config = baseconfig(460, 480);
  if isempty(pos)
    error('d3:waffle', 'needs values: d3.waffle(values) or d3.waffle(labels, values).');
  elseif numel(pos) == 1
    values = pos{1}; labels = [];
  else
    labels = pos{1}; values = pos{2};
  end
  values = double(values(:)).';
  labels = catlabels(labels, numel(values));
  items = cell(1, numel(values));
  for k = 1:numel(values); items{k} = struct('name', labels{k}, 'value', values(k)); end
  data = items;
end
%=============================================================================
