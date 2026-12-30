%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the d3 module for Nelson.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
% scriptTag = library(lib)
%   Resolve one or more D3 library sources into HTML <script> fragments. 'lib' is
%   a single source or a cell array of sources (loaded in order, so add-ons come
%   after the core library). Each source is one of:
%     'auto' / 'local' / 'bundled' / 'inline' / 'offline'  (default) inline the
%              copy of d3.min.js bundled with this module, so charts render
%              offline with no network access.
%     'cdn'    load the core library from the public jsDelivr CDN.
%     'sankey' inline the bundled d3-sankey add-on (for d3.sankey), after core.
%     'worldmap'  inline the bundled world GeoJSON as window.__nlsWorld (for
%              d3.choropleth), so world maps render offline.
%     an http(s) URL   load from that URL.
%     a path to a .js file   inline that file.
%   A bare add-on name is expanded so the core library loads first.
function scriptTag = library(lib)
  if nargin < 1 || isempty(lib)
    lib = 'auto';
  end
  if ~iscell(lib)
    if isExtra(lib)
      lib = {'auto', lib};
    else
      scriptTag = resolveOne(lib);
      return
    end
  end
  if ~hasCore(lib)
    lib = [{'auto'}, lib(:).'];
  end
  parts = cell(1, numel(lib));
  for k = 1:numel(lib)
    parts{k} = resolveOne(lib{k});
  end
  scriptTag = strjoin(parts, newline);
end
%=============================================================================
function tf = isExtra(lib)
  if ~(ischar(lib) || isStringScalar(lib))
    tf = false;
    return
  end
  tf = any(strcmp(lower(strtrim(char(lib))), {'sankey', 'worldmap', 'hexbin', 'wordcloud'}));
end
%=============================================================================
function tf = hasCore(lib)
  cores = {'auto', 'local', 'bundled', 'inline', 'offline', 'cdn'};
  tf = false;
  for k = 1:numel(lib)
    if ischar(lib{k}) || isStringScalar(lib{k})
      if any(strcmp(lower(strtrim(char(lib{k}))), cores))
        tf = true;
        return
      end
    end
  end
end
%=============================================================================
function tag = resolveOne(lib)
  key = lower(strtrim(char(lib)));
  switch key
    case {'auto', 'local', 'bundled', 'inline', 'offline'}
      p = vendorpath();
      if ~isfile(p)
        if strcmp(key, 'auto')
          tag = coreCdnTag();
          return
        end
        error('d3:libraryMissing', ['No bundled D3 found at "%s". ', ...
          'Use the ''cdn'' library instead.'], p);
      end
      tag = inlineFile(p);
    case 'cdn'
      tag = coreCdnTag();
    case 'sankey'
      pf = [fileparts(vendorpath()), '/plugins/d3-sankey.min.js'];
      if isfile(pf)
        tag = inlineFile(pf);
      else
        tag = ['<script src="https://cdn.jsdelivr.net/npm/d3-sankey@0.12.3', ...
          '/dist/d3-sankey.min.js"></script>'];
      end
    case 'hexbin'
      pf = [fileparts(vendorpath()), '/plugins/d3-hexbin.min.js'];
      if isfile(pf)
        tag = inlineFile(pf);
      else
        tag = ['<script src="https://cdn.jsdelivr.net/npm/d3-hexbin@0.2.2', ...
          '/build/d3-hexbin.min.js"></script>'];
      end
    case 'wordcloud'
      pf = [fileparts(vendorpath()), '/plugins/d3-cloud.min.js'];
      if isfile(pf)
        tag = inlineFile(pf);
      else
        tag = ['<script src="https://cdn.jsdelivr.net/npm/d3-cloud@1.2.7', ...
          '/build/d3.layout.cloud.js"></script>'];
      end
    case 'worldmap'
      tag = worldMapTag();
    otherwise
      raw = strtrim(char(lib));
      if startsWith(key, 'http')
        tag = sprintf('<script src="%s"></script>', raw);
      elseif isfile(raw)
        tag = inlineFile(raw);
      else
        error('d3:library', 'Unknown library source "%s".', raw);
      end
  end
end
%=============================================================================
function tag = worldMapTag()
  mp = [fileparts(vendorpath()), '/maps/world.json'];
  if ~isfile(mp)
    error('d3:mapMissing', 'No bundled world map found at "%s".', mp);
  end
  tag = ['<script>window.__nlsWorld=', fileread(mp), ';</script>'];
end
%=============================================================================
function tag = coreCdnTag()
  tag = ['<script src="https://cdn.jsdelivr.net/npm/d3@', ...
    libversion(), '/dist/d3.min.js"></script>'];
end
%=============================================================================
function tag = inlineFile(p)
  code = fileread(p);
  tag = ['<script>', newline, code, newline, '</script>'];
end
%=============================================================================
