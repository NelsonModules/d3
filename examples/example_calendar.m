%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the d3 module for Nelson.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
% Calendar heatmap of daily values.
dd = 1:366; vals = 5 + 4*sin(dd/9) + 3*cos(dd/23) + 2*rand(1, 366);
d3.calendar(vals, 2024).title('Daily activity').show();
%=============================================================================
