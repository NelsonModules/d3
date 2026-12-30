%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the d3 module for Nelson.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
% Hierarchical edge bundling.
grp = @(n, c) struct('name', n, 'children', {c});
lf = @(n) struct('name', n);
H = grp('root', { ...
  grp('core', { lf('types'), lf('eval'), lf('parse') }), ...
  grp('io', { lf('read'), lf('write'), lf('net') }), ...
  grp('ui', { lf('view'), lf('event'), lf('draw') }), ...
  grp('math', { lf('fft'), lf('stat'), lf('lin') }) });
links = { {'types','eval'}, {'eval','parse'}, {'read','net'}, {'write','read'}, ...
  {'view','draw'}, {'event','view'}, {'fft','lin'}, {'stat','lin'}, ...
  {'draw','types'}, {'net','event'}, {'eval','fft'}, {'parse','read'} };
d3.edgebundling(H, links).title('Edge bundling').show();
%=============================================================================
