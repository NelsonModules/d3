%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the d3 module for Nelson.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
% A heatmap of a matrix with a sequential color scale.
M = magic(10);
c = d3.heatmap(M).title('Magic square');
c.show();
%=============================================================================
