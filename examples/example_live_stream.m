%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the d3 module for Nelson.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
% A live, Nelson-driven streaming signal: the loop feeds new data each frame and
% refreshes the chart. Live refresh needs the WebView / WebAssembly display;
% elsewhere the first frame is shown.
x = linspace(0, 4*pi, 240);
c = d3.line(x, sin(x), 'Names', {'signal'});
c.title('Live signal');
c.domainY([-1.3 1.3]);
c.grid(true);
c.show();
for frame = 1:600
  y = sin(x + frame * 0.12) .* (0.6 + 0.4*sin(frame * 0.02));
  c.data(struct('x', x, 'series', {{struct('name', 'signal', 'y', y)}}));
  drawnow();
  sleep(0.03);
end
%=============================================================================
