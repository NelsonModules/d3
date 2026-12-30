%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the d3 module for Nelson.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
% js = pageruntime()
%   JavaScript source of the shared page runtime (thirdparty/marks/_runtime.js):
%   the helpers the render templates use through the nelson object (margin
%   convention, axes, scales, tooltip, accessors), _draw (build the svg and run a
%   render template) and the SVG/PNG export. Inlined into every rendered page so
%   charts run offline.
function js = pageruntime()
  root = fileparts(fileparts(fileparts(fileparts(mfilename('fullpath')))));
  p = [root, '/thirdparty/marks/_runtime.js'];
  if ~isfile(p)
    error('d3:runtimeMissing', 'The page runtime is missing at "%s".', p);
  end
  js = fileread(p);
end
%=============================================================================
