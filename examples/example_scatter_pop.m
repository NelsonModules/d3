%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the d3 module for Nelson.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
% Points that pop in one after another on load (a staggered D3 transition).
t = linspace(0, 2*pi, 120);
x = cos(t) .* (1 + 0.3*sin(5*t));
y = sin(t) .* (1 + 0.3*sin(5*t));
c = d3.scatter(x, y);
c.title('Bloom');
c.color('#ee6666');
c.animate(1400);
c.show();
%=============================================================================
