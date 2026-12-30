%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the d3 module for Nelson.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
% A treemap sizing each leaf by its value.
root = struct('name', 'root', 'children', {{ ...
  struct('name', 'A', 'value', 24), struct('name', 'B', 'value', 18), ...
  struct('name', 'C', 'value', 12), struct('name', 'D', 'value', 9), ...
  struct('name', 'E', 'value', 6) }});
c = d3.treemap(root).title('Shares');
c.show();
%=============================================================================
