%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the d3 module for Nelson.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
% Click a legend entry to hide or show a series.
x = 0:0.2:2*pi;
Y = [sin(x).', cos(x).', (0.5*sin(2*x)).'];
d3.line(x, Y, 'Names', {'sin', 'cos', 'harmonic'}).legendToggle().title('Signals').show();
%=============================================================================
