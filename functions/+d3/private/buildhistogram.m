%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the d3 module for Nelson.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
% [data, config] = buildhistogram(pos)
%   Normalize d3.histogram arguments. pos is {x} (a sample vector), with an
%   optional 'Bins', n. The binning is done by D3 on the page; data holds the
%   raw sample. config.bins is 0 for automatic binning.
function [data, config] = buildhistogram(pos)
  config = baseconfig(700, 440);
  config.grid = true;
  config.bins = 0;
  if isempty(pos)
    error('d3:histogram', 'd3.histogram needs a sample: d3.histogram(x).');
  end
  sample = double(pos{1}(:)).';
  rest = pos(2:end);
  for k = 1:2:numel(rest)
    if k + 1 <= numel(rest) && (ischar(rest{k}) || isStringScalar(rest{k})) ...
        && strcmpi(char(rest{k}), 'bins')
      config.bins = double(rest{k + 1});
    end
  end
  data = struct('values', {sample});
end
%=============================================================================
