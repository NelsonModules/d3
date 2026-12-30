%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the d3 module for Nelson.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
% Horizon chart of a time series.
tt = linspace(0, 8*pi, 240);
vals = sin(tt) .* (1 + 0.5*sin(tt/5)) + 0.3*sin(tt*3);
d3.horizon(vals).title('Horizon').show();
%=============================================================================
