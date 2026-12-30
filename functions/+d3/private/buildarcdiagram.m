%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the d3 module for Nelson.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
% [data, config] = buildarcdiagram(pos)
% Normalize the factory positional arguments into the render data and config.
function [data, config] = buildarcdiagram(pos)
  config = baseconfig(760, 300);
  if numel(pos) < 2
    error('d3:arcdiagram', 'needs node names and an N-by-2 link matrix.');
  end
  names = pos{1};
  if isstring(names); names = cellstr(names); end
  links = double(pos{2}) - 1;
  data = struct('nodes', {names(:).'}, 'links', links);
end
%=============================================================================
