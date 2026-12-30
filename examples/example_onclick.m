%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the d3 module for Nelson.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
% Click a bar; the data item is sent back to Nelson (live display).
c = d3.bar({'Q1','Q2','Q3','Q4'}, [12 19 7 15]).title('Click a bar');
c.onClick(@(info) fprintf('clicked %s = %g
', info.category, info.value));
c.show();
%=============================================================================
