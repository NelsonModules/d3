%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the d3 module for Nelson.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
% Arc diagram of nodes linked by arcs.
names = {'a','b','c','d','e','f','g','h','i','j'};
links = [1 3; 1 5; 2 4; 2 7; 3 6; 4 8; 5 9; 6 10; 7 9; 8 10; 1 2];
d3.arcdiagram(names, links).title('Arc diagram').show();
%=============================================================================
