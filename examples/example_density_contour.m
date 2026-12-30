%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the d3 module for Nelson.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
% Density contours over a scatter.
m = 400;
x = [0.7*randn(1, m) + 2, 1.1*randn(1, m) - 1];
y = [0.8*randn(1, m) + 1, 0.6*randn(1, m) - 2];
d3.density(x, y).title('Density').show();
%=============================================================================
