%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the d3 module for Nelson.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
% Three filled series stacked into a total over months.
x = 1:12;
Y = [2+0.4*x; 5+0.2*x; 3+0.3*x].';
c = d3.area(x, Y, 'Names', {'A', 'B', 'C'}, 'Title', 'Monthly volume');
c.show();
%=============================================================================
