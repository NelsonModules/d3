%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the d3 module for Nelson.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
% s = d3.fn(code)
%   Mark a piece of JavaScript as a function / expression for the rendered page.
%   The page turns the marked value back into a real function. Use it for an
%   advanced accessor or for a render function written by hand; the factories do
%   not need it. 'code' is a JavaScript expression, usually an arrow function.
%
%   Example (accessor):
%     c = d3.scatter(T, 'x', 'gdp', 'y', 'life');
%     c.config('r', d3.fn('d => Math.sqrt(d.pop) / 500'));
%     c.show();
function s = fn(code)
  s = jsfn(code);
end
%=============================================================================
