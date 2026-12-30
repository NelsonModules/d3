%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the d3 module for Nelson.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
% A bar chart of quarterly values with a title and axis labels.
c = d3.bar({'Q1', 'Q2', 'Q3', 'Q4'}, [128 196 143 205]);
c.title('Quarterly revenue');
c.ylabel('k EUR');
c.show();
%=============================================================================
