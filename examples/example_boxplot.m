%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the d3 module for Nelson.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
% Box plot across groups, as a one-line factory call (no JavaScript).
C = { 5 + 1.2*randn(1, 80), 7 + 1.6*randn(1, 80), 6 + 0.9*randn(1, 80), 8 + 2.0*randn(1, 80) };
d3.boxplot(C, {'alpha', 'beta', 'gamma', 'delta'}).title('Box plot').ylabel('value').show();
%=============================================================================
