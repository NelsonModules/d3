%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the d3 module for Nelson.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
% Marimekko / mosaic chart from a matrix.
M = [20 14 8 12; 10 18 6 14; 6 9 20 5];
d3.marimekko(M, {'A','B','C'}, {'North','South','East','West'}).title('Marimekko').show();
%=============================================================================
