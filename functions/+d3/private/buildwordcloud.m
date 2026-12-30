%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the d3 module for Nelson.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
% [data, config] = buildwordcloud(pos)
% Normalize the factory positional arguments into the render data and config.
function [data, config] = buildwordcloud(pos)
  config = baseconfig(640, 420);
  if numel(pos) < 2
    error('d3:wordcloud', 'needs words and sizes.');
  end
  words = pos{1};
  if isstring(words); words = cellstr(words); end
  sizes = double(pos{2}(:)).';
  items = cell(1, numel(words));
  for k = 1:numel(words); items{k} = struct('text', char(words{k}), 'size', sizes(k)); end
  data = items;
end
%=============================================================================
