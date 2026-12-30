%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the d3 module for Nelson.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
% Circle packing of a hierarchy.
leaf = @(n, v) struct('name', n, 'value', v);
node = @(n, c) struct('name', n, 'children', {c});
H = node('root', { ...
  node('Analysis', { leaf('stats', 18), leaf('fft', 12), leaf('opt', 9) }), ...
  node('Graphics', { leaf('plot', 22), leaf('surf', 14), leaf('image', 8) }), ...
  node('IO', { leaf('read', 10), leaf('write', 7) }), ...
  node('Core', { leaf('types', 16), leaf('eval', 20) }) });
d3.pack(H).title('Circle packing').show();
%=============================================================================
