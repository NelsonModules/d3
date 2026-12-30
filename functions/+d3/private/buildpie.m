%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the d3 module for Nelson.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
% [data, config] = buildpie(pos)
%   Normalize d3.pie arguments. pos is {values} or {labels, values}. data is an
%   array of {name, value}; the pie template draws the slices and labels.
function [data, config] = buildpie(pos)
  config = baseconfig(560, 460);
  config.legend = true;
  if isempty(pos)
    error('d3:pie', 'd3.pie needs values: d3.pie(values) or d3.pie(labels, values).');
  elseif numel(pos) == 1
    values = pos{1};
    labels = [];
  else
    labels = pos{1};
    values = pos{2};
  end
  values = double(values(:)).';
  labels = catlabels(labels, numel(values));
  items = cell(1, numel(values));
  for k = 1:numel(values)
    items{k} = struct('name', labels{k}, 'value', values(k));
  end
  data = items;
end
%=============================================================================
