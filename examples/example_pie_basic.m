%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the d3 module for Nelson.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
% A pie chart of shares with slice labels.
c = d3.pie({'Chrome', 'Firefox', 'Safari', 'Edge'}, [63 9 19 9]);
c.title('Browser share');
c.show();
%=============================================================================
