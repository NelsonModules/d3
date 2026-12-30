%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the d3 module for Nelson.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
% The fluent setters write the configuration in the vocabulary of D3.
c = d3.bar({'a', 'b'}, [1 2]);
c.title('T').xlabel('X').ylabel('Y');
assert_isequal(c.config('title'), 'T');
assert_isequal(c.config('xlabel'), 'X');
assert_isequal(c.config('ylabel'), 'Y');
%=============================================================================
c.size(500, 300);
assert_isequal(c.config('width'), 500);
assert_isequal(c.config('height'), 300);
%=============================================================================
c.margin(10);
assert_isequal(c.config('margin'), 10);
c.margin([5 6 7 8]);
assert_isequal(c.config('margin'), [5 6 7 8]);
%=============================================================================
c.scaleX('log').scaleY('linear');
assert_isequal(c.config('xType'), 'log');
assert_isequal(c.config('yType'), 'linear');
c.domainX([0 10]);
assert_isequal(c.config('xDomain'), [0 10]);
%=============================================================================
% A named palette expands to a list of colors; a single color sets 'color'.
c.color('tableau');
assert_istrue(iscell(c.config('colors')));
c.color('#ff0000');
assert_isequal(c.config('color'), '#ff0000');
%=============================================================================
% grid and legend are booleans.
c.grid(false).legend(true);
assert_isfalse(c.config('grid'));
assert_istrue(c.config('legend'));
%=============================================================================
% Channels: a field name is kept, a column index becomes 0-based for JS.
c.x('month').y(2);
assert_isequal(c.config('x'), 'month');
assert_isequal(c.config('y'), 1);
%=============================================================================
% config can read the whole struct and set a dotted path.
c.config('margin', 12);
assert_isequal(c.config('margin'), 12);
assert_istrue(isstruct(c.config()));
%=============================================================================
