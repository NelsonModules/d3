%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the d3 module for Nelson.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
% labels = catlabels(value, n)
%   Resolve category labels into a 1-by-n cell array of char. 'value' is a
%   cellstr, a string array, a numeric vector, or empty (then labels are the
%   numbers 1..n as text).
function labels = catlabels(value, n)
  if isempty(value)
    labels = cell(1, n);
    for k = 1:n
      labels{k} = sprintf('%d', k);
    end
    return
  end
  if isstring(value)
    value = cellstr(value);
  end
  if isnumeric(value)
    labels = cell(1, numel(value));
    for k = 1:numel(value)
      labels{k} = num2str(value(k));
    end
    return
  end
  if iscell(value)
    labels = cell(1, numel(value));
    for k = 1:numel(value)
      labels{k} = char(value{k});
    end
    return
  end
  error('d3:labels', 'Category labels must be a cellstr, string array or numeric vector.');
end
%=============================================================================
