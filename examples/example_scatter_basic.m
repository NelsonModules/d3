%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the d3 module for Nelson.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
% A scatter plot of x and y points with axes.
x = 1:20;
y = x + 3*sin(x);
c = d3.scatter(x, y).title('Scatter').xlabel('x').ylabel('y');
c.show();
%=============================================================================
