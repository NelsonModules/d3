%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the d3 module for Nelson.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
% q = quantile7(v, p)
%   The p-quantile (0 <= p <= 1) of a sorted ascending vector v, with linear
%   interpolation between order statistics (type 7, the method used by D3's
%   d3.quantile), so the Nelson-side statistics match the former in-page result.
function q = quantile7(v, p)
  n = numel(v);
  if n == 0
    q = NaN;
    return
  end
  if n == 1
    q = v(1);
    return
  end
  h = (n - 1) * p;
  lo = floor(h);
  if lo + 2 > n
    q = v(n);
    return
  end
  q = v(lo + 1) + (h - lo) * (v(lo + 2) - v(lo + 1));
end
%=============================================================================
