%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the d3 module for Nelson.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
% [data, config] = buildtreemap(pos)
%   Normalize d3.treemap arguments. pos is {root}, a hierarchy struct (see
%   buildtree); leaves carry a value. data is the root struct; the treemap
%   template sizes each leaf by value with d3.treemap.
function [data, config] = buildtreemap(pos)
  config = baseconfig(760, 500);
  if isempty(pos) || ~isstruct(pos{1})
    error('d3:treemap', 'd3.treemap needs a hierarchy struct: d3.treemap(root).');
  end
  data = pos{1};
end
%=============================================================================
