%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the d3 module for Nelson.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
% Two series per category drawn side by side, with a legend.
labels = {'Jan', 'Feb', 'Mar', 'Apr'};
Y = [10 7; 12 9; 8 11; 15 13];
c = d3.bar(labels, Y, 'Names', {'2023', '2024'}, 'Title', 'Sales');
c.show();
%=============================================================================
