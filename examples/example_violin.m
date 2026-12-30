%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the d3 module for Nelson.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
% Violin plot per group, as a one-line factory call.
C = { 5 + 1.0*randn(1, 120), 7 + 1.8*randn(1, 120), 6 + 0.7*randn(1, 120), 8 + 1.4*randn(1, 120) };
d3.violin(C, {'A', 'B', 'C', 'D'}).title('Violin').ylabel('value').show();
%=============================================================================
