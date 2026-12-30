%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the d3 module for Nelson.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
% A single line over a numeric x axis.
x = linspace(0, 10, 50);
y = x .* sin(x);
c = d3.line(x, y).title('x sin(x)').xlabel('x').ylabel('y');
c.show();
%=============================================================================
