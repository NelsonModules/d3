%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the d3 module for Nelson.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
% d3.render is the escape hatch: data plus a hand-written D3 function.
fn = '(svg, data, config, d3, nelson) => { svg.append("circle").attr("r", data[0]); }';
c = d3.render([5 6 7], fn);
assert_isequal(class(c), 'd3.chart');
assert_isequal(c.Type, 'custom');
assert_isequal(c.Data, [5 6 7]);
h = c.html();
assert_istrue(~isempty(strfind(h, 'append(\"circle\")')) || ~isempty(strfind(h, 'append("circle")')));
%=============================================================================
% d3.fn marks a JavaScript accessor; the mark is carried into the page.
s = d3.fn('d => d.value');
assert_istrue(startsWith(s, '@js:'));
c = d3.scatter([1 2], [3 4]);
c.config('r', d3.fn('d => 5'));
assert_istrue(~isempty(strfind(c.json(), '@js:')));
%=============================================================================
% A chart with no render function cannot be shown or exported.
c = d3.chart('empty');
msg = '';
try
  c.html();
catch e
  msg = e.identifier;
end
assert_isequal(msg, 'd3:noRender');
%=============================================================================
% json carries the data and config but not the render source.
c = d3.bar({'a'}, [1]);
j = c.json();
assert_istrue(~isempty(strfind(j, 'categories')));
assert_istrue(isempty(strfind(j, 'scaleBand')));
%=============================================================================
% The page is themeable and sizeable.
c = d3.bar({'a'}, [1]).theme('dark');
h = c.html('Width', 400, 'Height', 300);
assert_istrue(~isempty(strfind(h, '#1e1e1e')));
assert_istrue(~isempty(strfind(h, '400px')));
%=============================================================================
