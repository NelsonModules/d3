%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the d3 module for Nelson.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
% [data, config] = buildline(pos)
%   Normalize d3.line arguments. pos is {y} or {x, Y}. Y is a vector (one line)
%   or a matrix (one line per column, rows aligned with x). data holds the x
%   values and one y array per series; the line template draws it.
function [data, config] = buildline(pos)
  config = baseconfig(760, 440);
  config.grid = true;
  config.xType = 'linear';
  if isempty(pos)
    error('d3:line', 'd3.line needs y: d3.line(y) or d3.line(x, Y).');
  elseif numel(pos) == 1
    Y = pos{1};
    if isvector(Y)
      Y = Y(:);
    end
    x = 1:size(Y, 1);
  else
    x = pos{1};
    Y = pos{2};
    if isvector(Y)
      Y = Y(:);
    end
  end
  if isdatetime(x)
    % milliseconds since the epoch, drawn on a time scale by the template.
    x = posixtime(x(:)).' * 1000;
    config.xType = 'time';
  end
  x = double(x(:)).';
  series = cell(1, size(Y, 2));
  for j = 1:size(Y, 2)
    series{j} = struct('name', sprintf('Series %d', j), 'y', double(Y(:, j)).');
  end
  data = struct('x', {x}, 'series', {series});
end
%=============================================================================
