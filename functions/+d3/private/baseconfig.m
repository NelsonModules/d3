%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the d3 module for Nelson.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
% config = baseconfig(w, h)
%   A baseline configuration struct shared by the family normalizers: the drawing
%   size and the default categorical palette. Normalizers add their own fields.
function config = baseconfig(w, h)
  if nargin < 1 || isempty(w)
    w = 700;
  end
  if nargin < 2 || isempty(h)
    h = 420;
  end
  colors = colorset(9);
  config = struct('width', double(w), 'height', double(h), 'colors', {colors(:).'});
end
%=============================================================================
