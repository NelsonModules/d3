%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the d3 module for Nelson.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
% Brush an x range; the selection is sent back to Nelson (live display).
x = 1:60;
y = cumsum(randn(1, 60));
c = d3.line(x, y).title('Brush to select a range');
c.onBrush(@(r) fprintf('selected x: %g to %g
', r.x0, r.x1));
c.show();
%=============================================================================
