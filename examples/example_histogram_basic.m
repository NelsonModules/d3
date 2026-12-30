%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the d3 module for Nelson.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
% A histogram of a sample binned by D3.
x = randn(1, 800);
c = d3.histogram(x, 'Bins', 24).title('Normal sample').xlabel('value').ylabel('count');
c.show();
%=============================================================================
