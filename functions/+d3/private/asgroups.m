%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the d3 module for Nelson.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
% [vectors, names] = asgroups(pos)
%   Resolve the positional arguments of d3.boxplot / d3.violin into a cell of
%   sample vectors and their labels. pos{1} is a cell of vectors (one per group)
%   or a numeric matrix (one column per group); pos{2} is optional labels.
function [vectors, names] = asgroups(pos)
  if isempty(pos)
    error('d3:groups', 'needs a cell of sample vectors or a matrix.');
  end
  G = pos{1};
  if iscell(G)
    k = numel(G);
    vectors = cell(1, k);
    for i = 1:k
      vectors{i} = double(G{i}(:)).';
    end
  else
    M = double(G);
    k = size(M, 2);
    vectors = cell(1, k);
    for i = 1:k
      vectors{i} = M(:, i).';
    end
  end
  if numel(pos) >= 2
    names = catlabels(pos{2}, numel(vectors));
  else
    names = catlabels([], numel(vectors));
  end
end
%=============================================================================
