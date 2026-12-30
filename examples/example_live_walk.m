%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the d3 module for Nelson.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
% A live bar chart doing a random walk, driven from Nelson. Live refresh needs
% the WebView / WebAssembly display; elsewhere the first frame is shown.
labels = {'A', 'B', 'C', 'D', 'E', 'F', 'G', 'H'};
v = 50 * ones(1, numel(labels));
c = d3.bar(labels, v);
c.title('Random walk');
c.domainY([0 100]);
c.color('tableau');
c.show();
for frame = 1:600
  v = min(100, max(0, v + 6 * (rand(1, numel(labels)) - 0.5)));
  c.data(struct('categories', {labels}, 'series', {{struct('name', 'v', 'values', v)}}));
  drawnow();
  sleep(0.05);
end
%=============================================================================
