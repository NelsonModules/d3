%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the d3 module for Nelson.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
% Beeswarm plot (1D force layout).
vals = [1.2*randn(1, 80) + 4, 1.0*randn(1, 60) + 8];
d3.beeswarm(vals).title('Beeswarm').show();
%=============================================================================
