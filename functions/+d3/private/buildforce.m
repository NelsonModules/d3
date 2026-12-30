%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the d3 module for Nelson.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
% [data, config] = buildforce(pos)
%   Normalize d3.force arguments. pos is {nodes, links}. nodes is a cellstr of
%   names (or a struct array with an id field). links is an N-by-2 or N-by-3
%   matrix of 1-based node indices (source, target, weight), or a struct array
%   with source/target/value fields. data holds {nodes, links} for the force
%   template.
function [data, config] = buildforce(pos)
  config = baseconfig(720, 540);
  if numel(pos) < 2
    error('d3:force', 'd3.force needs nodes and links: d3.force(nodes, links).');
  end
  ids = asnodeids(pos{1});
  nodeObjs = cell(1, numel(ids));
  for k = 1:numel(ids)
    nodeObjs{k} = struct('id', ids{k});
  end
  links = pos{2};
  if isnumeric(links)
    linkObjs = cell(1, size(links, 1));
    for r = 1:size(links, 1)
      s = ids{links(r, 1)};
      t = ids{links(r, 2)};
      if size(links, 2) >= 3
        w = links(r, 3);
      else
        w = 1;
      end
      linkObjs{r} = struct('source', s, 'target', t, 'value', w);
    end
  elseif isstruct(links)
    linkObjs = cell(1, numel(links));
    for r = 1:numel(links)
      linkObjs{r} = links(r);
    end
  elseif iscell(links)
    linkObjs = links(:).';
  else
    error('d3:force', 'links must be a numeric matrix or a struct array.');
  end
  data = struct('nodes', {nodeObjs}, 'links', {linkObjs});
end
%=============================================================================
function ids = asnodeids(nodes)
  if iscell(nodes)
    ids = cell(1, numel(nodes));
    for k = 1:numel(nodes)
      ids{k} = char(nodes{k});
    end
  elseif isstring(nodes)
    ids = cellstr(nodes);
    ids = ids(:).';
  elseif isstruct(nodes)
    ids = cell(1, numel(nodes));
    for k = 1:numel(nodes)
      ids{k} = char(nodes(k).id);
    end
  else
    error('d3:force', 'nodes must be a cellstr, string array or struct array.');
  end
end
%=============================================================================
