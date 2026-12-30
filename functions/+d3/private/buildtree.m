%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the d3 module for Nelson.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
% [data, config] = buildtree(pos)
%   Normalize d3.tree arguments. pos is {root}, a hierarchy struct with fields
%   name and children (a cell or struct array of the same shape); leaves may
%   carry a value. data is the root struct; the tree template lays it out with
%   d3.hierarchy and d3.tree.
function [data, config] = buildtree(pos)
  config = baseconfig(760, 520);
  if isempty(pos) || ~isstruct(pos{1})
    error('d3:tree', 'd3.tree needs a hierarchy struct: d3.tree(root).');
  end
  data = pos{1};
end
%=============================================================================
