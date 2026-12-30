%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the d3 module for Nelson.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
% A node-link tree from a small hierarchy.
root = struct('name', 'root', 'children', {{ ...
  struct('name', 'Analysis', 'children', {{struct('name', 'stats'), struct('name', 'fft')}}), ...
  struct('name', 'Graphics', 'children', {{struct('name', 'plot'), struct('name', 'surf')}}) }});
c = d3.tree(root).title('Modules');
c.show();
%=============================================================================
