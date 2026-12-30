%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the d3 module for Nelson.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
% [data, config] = buildsankey(pos)
%   Normalize d3.sankey arguments. pos is {nodes, links}. nodes is a cellstr of
%   names. links is an N-by-3 matrix of 1-based node indices (source, target,
%   value) or a struct array with source/target/value (indices or names). data
%   holds {nodes, links} with 0-based indices for the d3-sankey layout.
function [data, config] = buildsankey(pos)
  config = baseconfig(780, 500);
  if numel(pos) < 2
    error('d3:sankey', 'd3.sankey needs nodes and links: d3.sankey(nodes, links).');
  end
  names = asnames(pos{1});
  nodeObjs = cell(1, numel(names));
  for k = 1:numel(names)
    nodeObjs{k} = struct('name', names{k});
  end
  links = pos{2};
  if isnumeric(links)
    linkObjs = cell(1, size(links, 1));
    for r = 1:size(links, 1)
      linkObjs{r} = struct('source', links(r, 1) - 1, 'target', links(r, 2) - 1, ...
        'value', links(r, 3));
    end
  elseif isstruct(links)
    linkObjs = cell(1, numel(links));
    for r = 1:numel(links)
      linkObjs{r} = resolveLink(links(r), names);
    end
  else
    error('d3:sankey', 'links must be a numeric matrix or a struct array.');
  end
  data = struct('nodes', {nodeObjs}, 'links', {linkObjs});
end
%=============================================================================
function names = asnames(nodes)
  if iscell(nodes)
    names = cell(1, numel(nodes));
    for k = 1:numel(nodes)
      names{k} = char(nodes{k});
    end
  elseif isstring(nodes)
    names = cellstr(nodes);
    names = names(:).';
  else
    error('d3:sankey', 'nodes must be a cellstr or string array.');
  end
end
%=============================================================================
function lk = resolveLink(s, names)
  lk = struct('source', toIndex(s.source, names), ...
    'target', toIndex(s.target, names), 'value', double(s.value));
end
%=============================================================================
function idx = toIndex(v, names)
  if ischar(v) || isStringScalar(v)
    idx = find(strcmp(names, char(v)), 1) - 1;
    if isempty(idx)
      error('d3:sankey', 'Unknown node "%s" in a link.', char(v));
    end
  else
    idx = double(v) - 1;
  end
end
%=============================================================================
