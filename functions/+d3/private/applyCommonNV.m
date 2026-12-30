%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the d3 module for Nelson.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
% applyCommonNV(c, nv)
%   Apply the Name/Value option tail of a factory call to the chart c, by routing
%   each option to the matching fluent method. This is what lets every factory
%   accept options like 'Title', 'Color', 'Width' in pure Nelson.
function applyCommonNV(c, nv)
  if mod(numel(nv), 2) ~= 0
    error('d3:factory', 'Name/Value arguments must come in pairs.');
  end
  for k = 1:2:numel(nv)
    name = lower(char(nv{k}));
    value = nv{k + 1};
    switch name
      case 'title'
        c.title(value);
      case 'subtitle'
        c.config('subtitle', char(value));
      case 'color'
        c.color(value);
      case 'colors'
        c.colors(value);
      case 'width'
        c.config('width', double(value));
      case 'height'
        c.config('height', double(value));
      case 'size'
        c.size(value(1), value(2));
      case 'margin'
        c.margin(value);
      case 'names'
        c.config('names', value);
      case 'theme'
        c.theme(value);
      case 'library'
        c.Library = value;
      case 'x'
        c.x(value);
      case 'y'
        c.y(value);
      case 'series'
        c.series(value);
      case 'label'
        c.label(value);
      case 'xlabel'
        c.xlabel(value);
      case 'ylabel'
        c.ylabel(value);
      case 'scalex'
        c.scaleX(value);
      case 'scaley'
        c.scaleY(value);
      case 'domainx'
        c.domainX(value);
      case 'domainy'
        c.domainY(value);
      case 'grid'
        c.grid(logical(value));
      case 'legend'
        c.legend(logical(value));
      case 'onready'
        c.OnReady = char(value);
      otherwise
        error('d3:factory', 'Unknown option "%s".', char(nv{k}));
    end
  end
end
%=============================================================================
