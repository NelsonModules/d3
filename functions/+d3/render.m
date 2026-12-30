%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the d3 module for Nelson.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
% c = d3.render(data, fn)
% c = d3.render(data, fn, config)
%   Build a chart from data and a D3 render function written by hand. This is the
%   advanced escape hatch for anything the factories (d3.bar, d3.line, ...) do
%   not cover: the full power of D3 is reachable. 'fn' is a JavaScript function
%   of the form (svg, data, config, d3, nelson) => { ... }, where 'svg' is a D3
%   selection of the page <svg>, 'data' is the data below, 'config' is the
%   optional config struct, and 'nelson' carries the render helpers (nelson.frame,
%   nelson.axes, nelson.acc, nelson.colorScale, nelson.tip, nelson.emit).
%
%   The common case needs no JavaScript: prefer a factory. Use d3.render only to
%   go beyond them.
%
%   Example:
%     fn = ['(svg, data, config, d3, nelson) => {', ...
%           '  const c = nelson.frame(svg, config);', ...
%           '  const x = d3.scaleLinear().domain([0, data.length-1]).range([0, c.innerW]);', ...
%           '  const y = d3.scaleLinear().domain([0, d3.max(data)]).nice().range([c.innerH, 0]);', ...
%           '  nelson.axes(c, x, y, config);', ...
%           '  c.g.append("path").attr("fill","none").attr("stroke","#5470c6")', ...
%           '   .attr("stroke-width",2).attr("d", d3.line().x((d,i)=>x(i)).y(d=>y(d))(data));', ...
%           '}'];
%     d3.render([3 1 4 1 5 9 2 6], fn).title('Custom').show();
function c = render(data, fn, config)
  if nargin < 2
    error('d3:render', 'Usage: d3.render(data, fn) or d3.render(data, fn, config).');
  end
  c = d3.chart('custom');
  c.Data = data;
  c.Render = stripmark(char(fn));
  if nargin >= 3 && ~isempty(config)
    if ~isstruct(config)
      error('d3:render', 'config must be a struct.');
    end
    c.Config = config;
  end
end
%=============================================================================
function src = stripmark(s)
  if startsWith(s, '@js:')
    src = s(5:end);
  else
    src = s;
  end
end
%=============================================================================
