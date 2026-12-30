%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the d3 module for Nelson.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
% Curves that draw themselves on load (a D3 stroke-dash transition).
x = linspace(0, 4*pi, 200);
Y = [sin(x).', (sin(x).*cos(2*x)).'];
c = d3.line(x, Y, 'Names', {'carrier','modulated'});
c.title('Signals');
c.animate(1800);
c.show();
%=============================================================================
