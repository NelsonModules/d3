%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the d3 module for Nelson.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
% Hexbin density of a scatter (needs the d3-hexbin add-on).
n = 1500;
x = [0.8*randn(1,n) + 2, 1.2*randn(1,n) - 1];
y = [0.9*randn(1,n) + 1, 0.7*randn(1,n) - 2];
d3.hexbin(x, y).title('Hexbin').show();
%=============================================================================
