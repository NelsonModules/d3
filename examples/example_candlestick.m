%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the d3 module for Nelson.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
% Candlestick (OHLC) chart from an N-by-4 matrix.
n = 30; base = 100; OHLC = zeros(n, 4); p = base;
for k = 1:n
  op = p; cl = op + (rand()-0.48)*6; hi = max(op,cl) + rand()*3; lo = min(op,cl) - rand()*3;
  OHLC(k, :) = [op hi lo cl]; p = cl;
end
d3.candlestick(OHLC).title('Candlestick').ylabel('price').show();
%=============================================================================
