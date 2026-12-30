%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the d3 module for Nelson.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
% Zoom and pan: wheel or drag to zoom, drag to pan (works in the page).
x = linspace(0, 20, 400);
y = sin(x) .* exp(-x/15);
d3.line(x, y).title('Zoom and pan').xlabel('x').zoom().show();
%=============================================================================
