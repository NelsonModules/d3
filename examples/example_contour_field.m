%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the d3 module for Nelson.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
% A contour plot of a smooth 2D field.
[X, Y] = meshgrid(linspace(-3, 3, 60), linspace(-3, 3, 60));
Z = 3*(1-X).^2.*exp(-X.^2-(Y+1).^2) - 10*(X/5-X.^3-Y.^5).*exp(-X.^2-Y.^2);
c = d3.contour(Z).title('Peaks');
c.show();
%=============================================================================
