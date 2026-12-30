%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the d3 module for Nelson.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
% A Sankey diagram of weighted flows between nodes.
nodes = {'Coal', 'Gas', 'Grid', 'Homes', 'Industry'};
links = [1 3 20; 2 3 15; 3 4 18; 3 5 17];
c = d3.sankey(nodes, links).title('Energy flow');
c.show();
%=============================================================================
