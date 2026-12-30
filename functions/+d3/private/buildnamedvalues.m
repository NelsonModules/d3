%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the d3 module for Nelson.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
% [data, config] = buildnamedvalues(pos)
% Normalize the factory positional arguments into the render data and config.
function [data, config] = buildnamedvalues(pos)
  config = baseconfig(600, 520);
  config.grid = true;
  if numel(pos) < 2
    error('d3:namedvalues', 'needs labels and values.');
  end
  values = double(pos{2}(:)).';
  names = catlabels(pos{1}, numel(values));
  data = struct('names', {names}, 'values', values);
end
%=============================================================================
