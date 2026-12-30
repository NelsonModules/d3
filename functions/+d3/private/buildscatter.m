%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the d3 module for Nelson.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
% [data, config] = buildscatter(pos)
%   Normalize d3.scatter arguments. pos is {x, y} or {x, y, size}. data is an
%   array of points {x, y, r}; the scatter template draws them with axes. For
%   field-named data pass a struct array and set channels with 'x','y' options.
function [data, config] = buildscatter(pos)
  config = baseconfig(680, 460);
  config.grid = true;
  if numel(pos) == 1 && (isstruct(pos{1}) || iscell(pos{1}))
    data = pos{1};
    return
  end
  if numel(pos) < 2
    error('d3:scatter', 'd3.scatter needs x and y: d3.scatter(x, y).');
  end
  x = double(pos{1}(:));
  y = double(pos{2}(:));
  if numel(x) ~= numel(y)
    error('d3:scatter', 'x and y must have the same number of elements.');
  end
  if numel(pos) >= 3
    r = double(pos{3}(:));
  else
    r = [];
  end
  n = numel(x);
  pts = cell(1, n);
  for k = 1:n
    if isempty(r)
      pts{k} = struct('x', x(k), 'y', y(k));
    else
      pts{k} = struct('x', x(k), 'y', y(k), 'r', r(k));
    end
  end
  data = pts;
end
%=============================================================================
