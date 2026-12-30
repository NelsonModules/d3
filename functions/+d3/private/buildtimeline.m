%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the d3 module for Nelson.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
% [data, config] = buildtimeline(pos)
% Normalize the factory positional arguments into the render data and config.
function [data, config] = buildtimeline(pos)
  config = baseconfig(760, 420);
  if isempty(pos)
    error('d3:timeline', 'needs tasks: a struct array with name/start/end, or (names, starts, ends).');
  end
  if isstruct(pos{1})
    T = pos{1};
    tasks = cell(1, numel(T));
    for k = 1:numel(T); tasks{k} = struct('name', char(T(k).name), 'start', double(T(k).start), 'end', double(T(k).end)); end
  else
    names = pos{1}; if isstring(names); names = cellstr(names); end
    starts = double(pos{2}(:)).'; ends = double(pos{3}(:)).';
    tasks = cell(1, numel(names));
    for k = 1:numel(names); tasks{k} = struct('name', char(names{k}), 'start', starts(k), 'end', ends(k)); end
  end
  data = tasks;
end
%=============================================================================
