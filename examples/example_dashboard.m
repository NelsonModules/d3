%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the d3 module for Nelson.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
% An interactive dashboard: native Nelson uicontrol widgets drive a live d3
% chart embedded in the same uifigure (show with 'Parent'). The chart also
% reports clicks back to a label. Needs the live WebView / WebAssembly desktop.
fig = uifigure('Name', 'd3 dashboard', 'Position', [100 100 780 560]);
lbl = uicontrol(fig, 'Style', 'text', 'String', 'click a point', ...
  'Position', [350 18 110 24]);
pals = {'tableau', 'pastel', 'dark2'};
mk = @(n) struct('x', linspace(0, 2*pi, n), ...
  'series', {{ struct('name', 'signal', 'y', sin(linspace(0, 2*pi, n))) }});

% the chart fills the top of the figure, above the controls
c = d3.line(linspace(0, 2*pi, 60), sin(linspace(0, 2*pi, 60))).title('Signal');
c.show('Parent', fig, 'Position', [20 56 740 480]);

% widgets -> chart (live)
uicontrol(fig, 'Style', 'slider', 'Min', 8, 'Max', 200, 'Value', 60, ...
  'Position', [20 18 320 24], 'Callback', @(s, e) c.data(mk(round(get(s, 'Value')))));
uicontrol(fig, 'Style', 'popupmenu', 'String', pals, ...
  'Position', [560 18 180 24], 'Callback', @(s, e) c.color(pals{get(s, 'Value')}).update());

% chart -> widget (click)
c.onClick(@(info) set(lbl, 'String', sprintf('x = %.2f', info.x)));
%=============================================================================
