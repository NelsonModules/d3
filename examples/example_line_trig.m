%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the d3 module for Nelson.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
% Two smooth curves (sine and cosine) over a numeric x axis.
x = 0:0.2:2*pi;
Y = [sin(x).', cos(x).'];
c = d3.line(x, Y, 'Names', {'sin', 'cos'});
c.title('sin and cos');
c.show();
%=============================================================================
