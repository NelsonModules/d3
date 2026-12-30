%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the d3 module for Nelson.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
% A node-link graph laid out by a force simulation.
nodes = {'A', 'B', 'C', 'D', 'E', 'F', 'G'};
links = [1 2 1; 1 3 2; 2 4 1; 3 4 1; 4 5 2; 5 6 1; 6 7 1; 2 7 1];
c = d3.force(nodes, links).title('Network');
c.show();
%=============================================================================
