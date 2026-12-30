%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the d3 module for Nelson.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
% [data, config] = buildboxplot(pos)
%   Normalize d3.boxplot arguments. The five-number summary (min, q1, median, q3,
%   max) is computed here in Nelson, so the template only draws it. pos{1} is a
%   cell of sample vectors or a matrix (one column per group); pos{2} is optional
%   labels.
function [data, config] = buildboxplot(pos)
  config = baseconfig(700, 460);
  config.grid = true;
  [vectors, names] = asgroups(pos);
  k = numel(vectors);
  stats = cell(1, k);
  for i = 1:k
    v = sort(vectors{i});
    stats{i} = struct('name', names{i}, 'min', v(1), 'q1', quantile7(v, 0.25), ...
      'med', quantile7(v, 0.5), 'q3', quantile7(v, 0.75), 'max', v(end));
  end
  data = struct('groups', {stats});
end
%=============================================================================
