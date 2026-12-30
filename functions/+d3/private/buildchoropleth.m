%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the d3 module for Nelson.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
% [data, config] = buildchoropleth(pos)
%   Normalize d3.choropleth arguments. pos is {names, values}, where names are
%   country names matching the bundled world map (for example 'France',
%   'Brazil') and values are the numbers to color by. data is an array of
%   {name, value}; the choropleth template joins them on the map features.
function [data, config] = buildchoropleth(pos)
  config = baseconfig(820, 460);
  config.scheme = 'Blues';
  if numel(pos) < 2
    error('d3:choropleth', 'd3.choropleth needs names and values: d3.choropleth(names, values).');
  end
  names = pos{1};
  values = double(pos{2}(:)).';
  if isstring(names)
    names = cellstr(names);
  end
  if ~iscell(names) || numel(names) ~= numel(values)
    error('d3:choropleth', 'names must be a cellstr with one entry per value.');
  end
  items = cell(1, numel(values));
  for k = 1:numel(values)
    items{k} = struct('name', char(names{k}), 'value', values(k));
  end
  data = items;
end
%=============================================================================
