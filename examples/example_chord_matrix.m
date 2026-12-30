%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the d3 module for Nelson.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
% A chord diagram of flows between four groups.
M = [11 5 3 2; 4 9 2 6; 3 2 8 1; 2 5 1 7];
c = d3.chord(M, {'North', 'South', 'East', 'West'}).title('Flows');
c.show();
%=============================================================================
