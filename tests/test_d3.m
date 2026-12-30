%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the d3 module for Nelson.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
assert_isequal(d3_version(), '1.0.0');
%=============================================================================
% A factory returns a d3.chart with a family type and a render function.
c = d3.bar({'a', 'b', 'c'}, [1 2 3]);
assert_isequal(class(c), 'd3.chart');
assert_isequal(c.Type, 'bar');
assert_istrue(~isempty(c.Render));
%=============================================================================
% The data normalizes to categories and series.
d = c.data();
assert_isequal(d.categories, {'a', 'b', 'c'});
assert_isequal(numel(d.series), 1);
assert_isequal(d.series{1}.values, [1 2 3]);
%=============================================================================
% An empty chart can be created and filled with render / data later.
c = d3.chart('custom');
assert_isequal(c.Type, 'custom');
assert_istrue(isempty(c.Render));
%=============================================================================
