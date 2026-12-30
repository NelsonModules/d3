%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the d3 module for Nelson.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
% Streamgraph of several series (one per column).
T = 40; tt = linspace(0, 6*pi, T);
Y = [6+4*sin(tt+0.3); 5+3*sin(tt+1.2); 7+5*sin(tt+2.4); 4+3*sin(tt+3.1); 5+4*sin(tt+4.0)].';
Y = max(0.2, Y);
d3.streamgraph(Y, 'Names', {'A', 'B', 'C', 'D', 'E'}).title('Streamgraph').show();
%=============================================================================
