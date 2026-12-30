%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the d3 module for Nelson.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
% c = makechart(name, args)
%   Build a chart of the given family from a factory argument list. This is the
%   single generic entry the generated factory wrappers call. It looks the family
%   up in the registry, splits the data arguments from the Name/Value tail, runs
%   the family argument normalizer, loads the render template, and applies the
%   common options. The user only ever writes Nelson.
function c = makechart(name, args)
  info = families(name);
  [pos, nv] = splitnv(args);
  % A Nelson table is accepted as the data: its rows become a struct array, so
  % the channel options (x, y, ...) can address its columns by name.
  if ~isempty(pos) && istable(pos{1})
    pos{1} = table2struct(pos{1});
  end
  [data, config] = feval(info.builder, pos);
  c = d3.chart(info.type);
  c.Data = data;
  c.Config = config;
  c.Render = templatesrc(info.template);
  if ~isempty(info.addons)
    c.Library = [{'auto'}, info.addons(:).'];
  end
  applyCommonNV(c, nv);
end
%=============================================================================
function src = templatesrc(template)
  root = fileparts(fileparts(fileparts(fileparts(mfilename('fullpath')))));
  p = [root, '/thirdparty/marks/', template, '.js'];
  if ~isfile(p)
    error('d3:templateMissing', 'The render template "%s.js" is missing.', template);
  end
  src = fileread(p);
end
%=============================================================================
