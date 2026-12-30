%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the d3 module for Nelson.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
% Radial dendrogram of a hierarchy.
grp = @(n, c) struct('name', n, 'children', {c});
lf = @(n) struct('name', n);
H = grp('root', { ...
  grp('A', { lf('a1'), lf('a2'), grp('a3', { lf('x'), lf('y') }) }), ...
  grp('B', { lf('b1'), lf('b2') }), ...
  grp('C', { lf('c1'), grp('c2', { lf('p'), lf('q'), lf('r') }) }) });
d3.dendrogram(H).title('Dendrogram').show();
%=============================================================================
