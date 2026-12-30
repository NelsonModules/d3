%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the d3 module for Nelson.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
% The default library inlines the bundled d3.min.js for offline rendering.
c = d3.bar({'a', 'b'}, [1 2]);
h = c.html();
assert_istrue(length(h) > 250000);
assert_istrue(~isempty(strfind(h, 'https://d3js.org')) || length(h) > 250000);
%=============================================================================
% The 'cdn' library loads D3 from a CDN URL (short page).
h = c.html('Library', 'cdn');
assert_istrue(~isempty(strfind(h, 'cdn.jsdelivr.net/npm/d3@')));
assert_istrue(length(h) < 100000);
%=============================================================================
% The sankey add-on and the world map are available as extra sources.
c = d3.bar({'a'}, [1]);
h = c.html('Library', {'auto', 'sankey'});
assert_istrue(~isempty(strfind(h, 'sankeyLinkHorizontal')));
h = c.html('Library', {'auto', 'worldmap'});
assert_istrue(~isempty(strfind(h, '__nlsWorld')));
%=============================================================================
% An unknown library source is rejected.
msg = '';
try
  c.html('Library', 'nope');
catch e
  msg = e.identifier;
end
assert_isequal(msg, 'd3:library');
%=============================================================================
