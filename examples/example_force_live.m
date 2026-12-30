%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the d3 module for Nelson.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
% A force-directed graph whose layout settles live in the page (the D3 force
% simulation runs in the browser; no Nelson loop is needed).
nodes = {'core','ui','io','math','net','db','log','auth','api','test'};
links = [1 2 1; 1 3 1; 1 4 2; 1 7 1; 2 9 1; 3 6 1; 3 5 1; 5 9 1; ...
  6 8 1; 8 9 1; 9 10 1; 4 10 1; 2 8 1];
c = d3.force(nodes, links);
c.title('Dependency graph');
c.animate(true);
c.show();
%=============================================================================
