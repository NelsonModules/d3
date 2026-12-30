%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the d3 module for Nelson.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
% d3.chart  A data-driven D3 visualization.
%
%   A chart holds the data, a plain configuration struct and a D3 render
%   function. The render function draws the graphic with D3 (scales, axes,
%   shapes, layouts, the data join); the factories (d3.bar, d3.line, ...) build
%   one for you, so the common case is written entirely in Nelson, with no
%   JavaScript. The fluent methods below refine the chart in the vocabulary of
%   D3: size and the margin convention, scales, accessors, colors.
%
%   Every setter returns the chart, so calls can be chained:
%     d3.bar({'Jan','Feb','Mar'}, [10 7 13]).title('Sales').ylabel('units').show();
%
%   Chart methods:
%     data/render/config  - the data, the D3 render function, any config field
%     size/margin/title/xlabel/ylabel - layout
%     scaleX/scaleY/domainX/domainY   - scales
%     x/y/series/size2/label - channel accessors (field name or column index)
%     color/colors/grid/legend/theme/animate - style
%     json/html/save      - a self-contained HTML document (text / file)
%     show/update/close    - display live and refresh it
%     saveImage/copyImage/print - save/copy the rendered chart as a PNG
%     on/onClick/onHover   - events emitted by the render (live display)
%
%   See also: d3.render, d3.bar, d3.line, d3.scatter, d3.pie, d3.heatmap.
classdef chart < handle
  properties
    % Family name (bar, line, arc, force, tree, ...), informational.
    Type = ''
    % The data, serialized to JSON for the page (numeric, cell, or struct array).
    Data = []
    % Configuration the render function reads (width, height, margin, title,
    % scales, channel accessors, colors, ...). A plain struct.
    Config = struct()
    % D3 render function source: (svg, data, config, d3, nelson) => { ... }.
    Render = ''
    % Library source: 'auto' (bundled, offline), 'cdn', an URL, a .js path, or a
    % cell array also listing add-ons ('sankey', 'worldmap').
    Library = 'auto'
    % Visual theme: 'light' (default) or 'dark'.
    Theme = 'light'
    % Optional JavaScript run once after the chart first renders (the D3
    % selection of the <svg> is `svg` and the library is `d3`), for an entry
    % animation or a one-off tweak. Ignored by the live WebView display.
    OnReady = ''
  end
  properties (Access = private)
    Figure = []
    Component = []
    OwnsFigure = true
    TempFile = ''
    ClickFcn = []
    HoverFcn = []
    BrushFcn = []
    LastImage = ''
    LastSVG = ''
  end
  methods
    %=========================================================================
    function obj = chart(type)
      % c = d3.chart(type)  Create an empty chart with the given family name.
      if nargin >= 1 && ~isempty(type)
        obj.Type = char(type);
      end
      obj.Config = struct();
    end
    %=========================================================================
    function varargout = data(obj, value)
      % d = data(c)         read the chart data.
      % c = data(c, value)  set the chart data and refresh a live display.
      if nargin < 2
        varargout{1} = obj.Data;
        return
      end
      obj.Data = value;
      obj.update();
      if nargout > 0
        varargout{1} = obj;
      end
    end
    %=========================================================================
    function varargout = render(obj, fn)
      % src = render(c)     read the render function source.
      % c = render(c, fn)   set the D3 render function (a JavaScript string, or a
      %   value marked by d3.fn). This is the advanced escape hatch; the
      %   factories set it for you.
      if nargin < 2
        varargout{1} = obj.Render;
        return
      end
      obj.Render = unmarkfn(fn);
      obj.update();
      if nargout > 0
        varargout{1} = obj;
      end
    end
    %=========================================================================
    function varargout = config(obj, name, value)
      % cfg = config(c)            read the whole configuration struct.
      % v = config(c, name)        read one configuration field.
      % c = config(c, name, value) set one field (name is a dotted path).
      % c = config(c, struct)      merge a struct of fields.
      if nargin < 2
        varargout{1} = obj.Config;
        return
      end
      if nargin == 2
        if isstruct(name)
          obj.Config = mergeopts(obj.Config, name);
          obj.update();
          if nargout > 0
            varargout{1} = obj;
          end
        else
          varargout{1} = getpath(obj.Config, char(name), []);
        end
        return
      end
      obj.Config = setpath(obj.Config, char(name), value);
      obj.update();
      if nargout > 0
        varargout{1} = obj;
      end
    end
    %=========================================================================
    function obj = size(obj, w, h)
      % c = size(c, w, h)  Set the drawing size in pixels (the viewBox). The
      % display scales it to fit the window while keeping the aspect ratio.
      obj.setcfg('width', double(w));
      obj.setcfg('height', double(h));
    end
    %=========================================================================
    function obj = margin(obj, varargin)
      % c = margin(c, m)              same margin on every side.
      % c = margin(c, [t r b l])      explicit margins.
      % c = margin(c, t, r, b, l)     explicit margins.
      if numel(varargin) == 1
        obj.setcfg('margin', varargin{1});
      elseif numel(varargin) == 4
        obj.setcfg('margin', [varargin{1}, varargin{2}, varargin{3}, varargin{4}]);
      else
        error('d3:margin', 'Use margin(m), margin([t r b l]) or margin(t,r,b,l).');
      end
    end
    %=========================================================================
    function obj = title(obj, text)
      % c = title(c, text)  Set the chart title (centered, at the top).
      obj.setcfg('title', char(text));
    end
    %=========================================================================
    function obj = xlabel(obj, text)
      % c = xlabel(c, text)  Set the x-axis label (cartesian charts).
      obj.setcfg('xlabel', char(text));
    end
    %=========================================================================
    function obj = ylabel(obj, text)
      % c = ylabel(c, text)  Set the y-axis label (cartesian charts).
      obj.setcfg('ylabel', char(text));
    end
    %=========================================================================
    function obj = scaleX(obj, type)
      % c = scaleX(c, type)  Set the x-scale type ('linear','band','point',
      % 'log','time','utc','sqrt'), for render functions that honor it.
      obj.setcfg('xType', char(type));
    end
    %=========================================================================
    function obj = scaleY(obj, type)
      % c = scaleY(c, type)  Set the y-scale type (see scaleX).
      obj.setcfg('yType', char(type));
    end
    %=========================================================================
    function obj = domainX(obj, lohi)
      % c = domainX(c, [lo hi])  Fix the x-scale domain.
      obj.setcfg('xDomain', double(lohi(:)).');
    end
    %=========================================================================
    function obj = domainY(obj, lohi)
      % c = domainY(c, [lo hi])  Fix the y-scale domain.
      obj.setcfg('yDomain', double(lohi(:)).');
    end
    %=========================================================================
    function obj = x(obj, accessor)
      % c = x(c, accessor)  Set the x channel: a field name, a column index, or
      % a d3.fn accessor.
      obj.setcfg('x', channelValue(accessor));
    end
    %=========================================================================
    function obj = y(obj, accessor)
      % c = y(c, accessor)  Set the y channel (see x).
      obj.setcfg('y', channelValue(accessor));
    end
    %=========================================================================
    function obj = series(obj, accessor)
      % c = series(c, accessor)  Set the grouping channel that splits the data
      % into colored series (see x).
      obj.setcfg('series', channelValue(accessor));
    end
    %=========================================================================
    function obj = label(obj, accessor)
      % c = label(c, accessor)  Set the label channel (see x).
      obj.setcfg('label', channelValue(accessor));
    end
    %=========================================================================
    function obj = color(obj, value)
      % c = color(c, value)  Set the colors. 'value' is a named palette
      % ('category','tableau','pastel','set2','dark2','bright','vintage',
      % 'observable'), a single color, or a cell array of colors.
      if (ischar(value) || isStringScalar(value)) && ...
         any(strcmp(lower(char(value)), {'category', 'tableau', 'pastel', ...
           'set2', 'dark2', 'bright', 'vintage', 'observable'}))
        list = colorset(9, char(value));
        obj.setcfg('colors', list(:).');
      elseif iscell(value)
        obj.setcfg('colors', value(:).');
      else
        obj.setcfg('color', value);
      end
    end
    %=========================================================================
    function obj = colors(obj, list)
      % c = colors(c, list)  Set an explicit cell array of colors (cycled).
      if ~iscell(list)
        list = {list};
      end
      obj.setcfg('colors', list(:).');
    end
    %=========================================================================
    function obj = grid(obj, tf)
      % c = grid(c, tf)  Show or hide the axis grid (cartesian charts).
      if nargin < 2
        tf = true;
      end
      obj.setcfg('grid', logical(tf));
    end
    %=========================================================================
    function obj = legend(obj, tf)
      % c = legend(c, tf)  Show or hide the legend, for render functions that
      % draw one.
      if nargin < 2
        tf = true;
      end
      obj.setcfg('legend', logical(tf));
    end
    %=========================================================================
    function obj = legendToggle(obj, tf)
      % c = legendToggle(c, tf)  Make legend entries clickable to hide or show
      % a series (multi-series bar, line and area charts).
      if nargin < 2
        tf = true;
      end
      obj.setcfg('legendToggle', logical(tf));
    end
    %=========================================================================
    function obj = zoom(obj, tf)
      % c = zoom(c, tf)  Enable wheel/drag zoom and pan on a cartesian chart
      % (live or exported page). Mutually exclusive with brush.
      if nargin < 2
        tf = true;
      end
      obj.setcfg('zoom', logical(tf));
    end
    %=========================================================================
    function obj = transition(obj, tf)
      % c = transition(c, tf)  Cross-fade the live display on each data update,
      % so a dashboard feels smoother. Only affects the live WebView display.
      if nargin < 2
        tf = true;
      end
      obj.setcfg('transition', logical(tf));
    end
    %=========================================================================
    function obj = theme(obj, name)
      % c = theme(c, name)  Apply 'light' (default) or 'dark' styling.
      obj.Theme = lower(char(name));
      obj.update();
    end
    %=========================================================================
    function obj = animate(obj, value)
      % c = animate(c, false)        disable the entry animation.
      % c = animate(c, duration_ms)  set the entry animation duration.
      if islogical(value)
        obj.setcfg('animate', value);
      else
        obj.setcfg('animate', true);
        obj.setcfg('animateDuration', double(value));
      end
    end
    %=========================================================================
    function p = payload(obj)
      % p = payload(c)  The render payload struct (data, config, render) sent to
      % the page. The render carries the function source, marked for the page.
      p = struct();
      p.data = obj.Data;
      p.config = obj.Config;
      p.render = jsfn(obj.Render);
    end
    %=========================================================================
    function txt = json(obj, varargin)
      % txt = json(c)                  compact JSON of the data and config.
      % txt = json(c, 'pretty', true)  indented JSON.
      pretty = false;
      for k = 1:2:numel(varargin)
        if strcmpi(varargin{k}, 'pretty')
          pretty = logical(varargin{k + 1});
        end
      end
      txt = jsonencode(struct('data', obj.Data, 'config', obj.Config));
      if pretty
        txt = jsonprettyprint(txt);
      end
    end
    %=========================================================================
    function txt = html(obj, varargin)
      % txt = html(c, Name, Value, ...)  A self-contained HTML document string.
      %   Options: 'PageTitle', 'Width', 'Height', 'Theme', 'Toolbar', 'Library'.
      obj.requireRender();
      opts = parseRenderOptions(obj, varargin{:});
      scriptTag = library(opts.Library);
      txt = htmldoc(jsonencode(obj.payload()), scriptTag, opts);
    end
    %=========================================================================
    function filename = save(obj, filename, varargin)
      % f = save(c, filename, Name, Value, ...)  Write the HTML document to disk.
      writeTextFile(filename, obj.html(varargin{:}));
    end
    %=========================================================================
    function obj = show(obj, varargin)
      % c = show(c, Name, Value, ...)  Display the chart. In the WebView /
      % WebAssembly desktop it is embedded live in a UI figure and can be
      % refreshed with update; elsewhere a self-contained page is opened in the
      % HTML viewer (Qt) or the system browser.
      %   'Parent', p    draw the live chart inside an existing uifigure or
      %                  uipanel p (instead of its own figure), so it can sit
      %                  next to uicontrol widgets for an interactive dashboard.
      %   'Position', [x y w h]  where to place it in the parent (pixels, or a
      %                  normalized [0 0 1 1] when all values are <= 1; fills the
      %                  parent when omitted). Needs the live WebView display.
      obj.requireRender();
      opts = parseRenderOptions(obj, varargin{:});
      if ~isempty(opts.Parent) && ~strcmp(target(), 'webview')
        error('d3:embed', ['Parent (embedding the chart in a figure) needs the ', ...
          'live WebView/WebAssembly display. Use save() to export an HTML page.']);
      end
      switch target()
        case 'webview'
          obj.renderWebview(opts);
        case 'qt'
          obj.renderFile('qt', opts);
        otherwise
          obj.renderFile('cli', opts);
      end
    end
    %=========================================================================
    function obj = update(obj)
      % c = update(c)  Refresh the live display with the current data and config.
      if strcmp(target(), 'webview') && obj.isLive()
        set(obj.Component, 'Data', obj.payload());
      end
    end
    %=========================================================================
    function obj = on(obj, event, fcn)
      % c = on(c, event, fcn)  Register a callback for an event the render
      % emits. 'event' is 'click' or 'hover'. See onClick / onHover.
      switch lower(char(event))
        case 'click'
          obj.ClickFcn = validateFcn(fcn);
        case 'hover'
          obj.HoverFcn = validateFcn(fcn);
        otherwise
          error('d3:on', 'Unknown event "%s" (use ''click'' or ''hover'').', char(event));
      end
      obj.wireEvents();
    end
    %=========================================================================
    function obj = onClick(obj, fcn)
      % c = onClick(c, fcn)  Callback fired when the render emits a point click.
      % fcn receives a struct with the fields the render puts in the payload
      % (commonly dataIndex, name, value). Needs the live WebView display.
      obj.ClickFcn = validateFcn(fcn);
      obj.wireEvents();
    end
    %=========================================================================
    function obj = onHover(obj, fcn)
      % c = onHover(c, fcn)  Callback fired when the render emits a hover.
      obj.HoverFcn = validateFcn(fcn);
      obj.wireEvents();
    end
    %=========================================================================
    function obj = onBrush(obj, fcn)
      % c = onBrush(c, fcn)  Enable an x-axis brush and register a callback fired
      % when the selection changes (live WebView display). fcn receives a struct
      % with fields x0 and x1 (the selected data range), both [] when cleared.
      obj.setcfg('brush', true);
      obj.BrushFcn = validateFcn(fcn);
      obj.wireEvents();
    end
    %=========================================================================
    function filename = saveSVG(obj, filename)
      % f = saveSVG(c, filename)  Save the chart as an SVG file. D3 draws SVG
      % natively, so this is the chart's own vector output. Needs the live
      % WebView / WebAssembly display: call show first. Elsewhere, save() exports
      % a self-contained HTML page that embeds the same SVG.
      if ~strcmp(target(), 'webview') || ~obj.isLive()
        error('d3:saveSVG:webviewRequired', ['saveSVG needs the live ', ...
          'WebView/WebAssembly display; call show() first. Use save() to export ', ...
          'an HTML page instead.']);
      end
      obj.LastSVG = '';
      sendEventToHTMLSource(obj.Component, 'requestSVG', struct());
      started = tic();
      while isempty(obj.LastSVG) && toc(started) < 10
        drawnow();
        sleep(0.05);
      end
      if isempty(obj.LastSVG)
        error('d3:saveSVG', 'Timed out waiting for the chart SVG.');
      end
      writeTextFile(filename, obj.LastSVG);
    end
    %=========================================================================
    function filename = saveImage(obj, filename, varargin)
      % f = saveImage(c, filename, Name, Value, ...)  Save the chart as a PNG.
      % Needs the live WebView / WebAssembly display: call show first. Options:
      % 'Scale' (pixel ratio) and 'Background' (a CSS color). Elsewhere, use save
      % to export an HTML page, which embeds the SVG.
      if ~strcmp(target(), 'webview') || ~obj.isLive()
        error('d3:saveImage:webviewRequired', ['saveImage needs the live ', ...
          'WebView/WebAssembly display; call show() first. Use save() to export ', ...
          'an HTML page instead.']);
      end
      params = struct();
      for k = 1:2:numel(varargin)
        switch lower(char(varargin{k}))
          case 'scale'
            params.scale = double(varargin{k + 1});
          case 'background'
            params.background = char(varargin{k + 1});
        end
      end
      obj.LastImage = '';
      sendEventToHTMLSource(obj.Component, 'requestImage', params);
      started = tic();
      while isempty(obj.LastImage) && toc(started) < 10
        drawnow();
        sleep(0.05);
      end
      if isempty(obj.LastImage)
        error('d3:saveImage', 'Timed out waiting for the chart image.');
      end
      uri = obj.LastImage;
      comma = strfind(uri, ',');
      if ~isempty(comma)
        uri = uri(comma(1) + 1:end);
      end
      bytes = nelson.io.base64decode(uri);
      fid = fopen(filename, 'wb');
      if fid == -1
        error('d3:saveImage', 'Cannot open "%s" for writing.', char(filename));
      end
      cleaner = onCleanup(@() fclose(fid));
      fwrite(fid, bytes, 'uint8');
    end
    %=========================================================================
    function copyImage(obj)
      % copyImage(c)  Copy the chart image to the clipboard (live WebView only).
      if ~strcmp(target(), 'webview') || ~obj.isLive()
        error('d3:copyImage:webviewRequired', ...
          'copyImage needs the live WebView/WebAssembly display; call show() first.');
      end
      sendEventToHTMLSource(obj.Component, 'requestImage', struct('clipboard', true));
    end
    %=========================================================================
    function print(obj)
      % print(c)  Open the print dialog (save as PDF) for the live WebView page.
      if ~strcmp(target(), 'webview') || ~obj.isLive()
        error('d3:print:webviewRequired', ...
          'print needs the live WebView/WebAssembly display; call show() first.');
      end
      sendEventToHTMLSource(obj.Component, 'print', struct());
    end
    %=========================================================================
    function comp = component(obj)
      % comp = component(c)  The live uihtml component (after show), or [] when
      % not live. Use it to place the chart in any Nelson container or layout
      % (for example comp.Layout.Row = 1 in a uigridlayout, or set its Parent):
      % the chart keeps driving it (update, onClick) through this same handle.
      if obj.isLive()
        comp = obj.Component;
      else
        comp = [];
      end
    end
    %=========================================================================
    function fig = figure(obj)
      % fig = figure(c)  The figure or container the chart is shown in (after
      % show), or [] when not live.
      if obj.isLive()
        fig = obj.Figure;
      else
        fig = [];
      end
    end
    %=========================================================================
    function close(obj)
      % close(c)  Close the display opened by show. Only a figure the chart
      % created itself is closed; an embedded chart (shown with 'Parent') leaves
      % the caller's figure alone and just drops its component.
      if obj.isLive() && obj.OwnsFigure
        close(obj.Figure);
      end
      obj.Figure = [];
      obj.Component = [];
    end
    %=========================================================================
    function disp(obj)
      fprintf('  d3.chart  type=%s  render=%d bytes\n', obj.Type, numel(obj.Render));
    end
    %=========================================================================
    function display(obj)
      name = inputname(1);
      if ~isempty(name)
        fprintf('\n%s =\n\n', name);
      end
      disp(obj);
      fprintf('\n');
    end
  end
  %===========================================================================
  methods (Access = private)
    function setcfg(obj, name, value)
      obj.Config.(name) = value;
      obj.update();
    end
    %=========================================================================
    function requireRender(obj)
      if isempty(obj.Render)
        error('d3:noRender', ['This chart has no render function. Build it with ', ...
          'a factory (d3.bar, d3.line, ...) or set one with d3.render / render().']);
      end
    end
    %=========================================================================
    function tf = isLive(obj)
      tf = ~isempty(obj.Figure) && ~isempty(obj.Component);
      if tf
        try
          tf = ishandle(obj.Figure);
        catch
          tf = false;
        end
      end
    end
    %=========================================================================
    function wireEvents(obj)
      if obj.isLive()
        set(obj.Component, 'HTMLEventReceivedFcn', @(s, e) obj.handleEvent(s, e));
      end
    end
    %=========================================================================
    function [bg, fg] = themeBits(obj)
      if strcmp(obj.Theme, 'dark')
        bg = '#1e1e1e';
        fg = '#e6e6e6';
      else
        bg = '#ffffff';
        fg = '#333333';
      end
    end
    %=========================================================================
    function renderWebview(obj, opts)
      if ~obj.isLive()
        if ~isempty(opts.Parent)
          % Embed the live chart in a parent the caller owns (a uifigure,
          % uipanel, uitab or uigridlayout), next to uicontrol widgets.
          obj.OwnsFigure = false;
          obj.Figure = opts.Parent;
          obj.Component = uihtml(opts.Parent);
        else
          obj.OwnsFigure = true;
          obj.Figure = uifigure('Name', opts.PageTitle);
          if opts.Width > 0 && opts.Height > 0
            p = get(obj.Figure, 'Position');
            set(obj.Figure, 'Position', [p(1), p(2), opts.Width, opts.Height]);
          end
          obj.Component = uihtml(obj.Figure);
        end
        set(obj.Component, 'HTMLEventReceivedFcn', @(s, e) obj.handleEvent(s, e));
        [bg, ~] = obj.themeBits();
        set(obj.Component, 'HTMLSource', livepage(library(opts.Library), bg));
        obj.placeComponent(opts.Position, opts.Layout);
      end
      set(obj.Component, 'Data', obj.payload());
    end
    %=========================================================================
    function placeComponent(obj, position, layout)
      % Position the live component in its parent. 'layout' [row col] places it
      % in a uigridlayout cell; 'position' [x y w h] places it absolutely
      % (normalized when all values are <= 1, else pixels); with neither it
      % fills the parent (AutoResizeChildren keeps it tracking the size, and the
      % page svg is viewBox-based, so no SizeChangedFcn is needed).
      try
        if ~isempty(layout)
          layout = double(layout(:)).';
          obj.Component.Layout.Row = layout(1);
          obj.Component.Layout.Column = layout(2);
        elseif ~isempty(position)
          position = double(position(:)).';
          if numel(position) == 4 && all(position <= 1)
            set(obj.Component, 'Units', 'normalized');
          else
            set(obj.Component, 'Units', 'pixels');
          end
          set(obj.Component, 'Position', position);
        else
          set(obj.Component, 'Units', 'normalized');
          set(obj.Component, 'Position', [0, 0, 1, 1]);
        end
      catch
      end
    end
    %=========================================================================
    function handleEvent(obj, ~, event)
      switch event.HTMLEventName
        case 'image'
          data = event.HTMLEventData;
          if isstruct(data) && isfield(data, 'data')
            obj.LastImage = data.data;
          end
        case 'svg'
          data = event.HTMLEventData;
          if isstruct(data) && isfield(data, 'data')
            obj.LastSVG = data.data;
          end
        case 'pointClick'
          dispatchPoint(obj.ClickFcn, event.HTMLEventData);
        case 'pointHover'
          dispatchPoint(obj.HoverFcn, event.HTMLEventData);
        case 'brush'
          if ~isempty(obj.BrushFcn)
            f = obj.BrushFcn;
            f(event.HTMLEventData);
          end
      end
    end
    %=========================================================================
    function renderFile(obj, mode, opts)
      htmlText = obj.html('PageTitle', opts.PageTitle, 'Width', opts.Width, ...
        'Height', opts.Height, 'Theme', opts.Theme, 'Toolbar', opts.Toolbar, ...
        'Library', opts.Library);
      if isempty(obj.TempFile)
        obj.TempFile = [tempname(), '.html'];
      end
      writeTextFile(obj.TempFile, htmlText);
      if strcmp(mode, 'qt') && obj.openInViewer(obj.TempFile)
        return
      end
      openInSystemBrowser(obj.TempFile);
    end
    %=========================================================================
    function ok = openInViewer(obj, htmlFile)
      ok = false;
      if exist('web') == 0
        return
      end
      try
        [~, viewer] = web(htmlFile, '-new');
        ok = ~isempty(viewer) && isobject(viewer);
        if ok
          try
            if strcmp(viewer.getBackend(), 'fallback')
              ok = false;
            end
          catch
          end
        end
      catch
        ok = false;
      end
    end
  end
end
%=============================================================================
function value = channelValue(accessor)
  % A channel is a field name (char), a column index (numeric), or a d3.fn
  % accessor (already marked). Convert a 1-based column index to 0-based for JS.
  if isnumeric(accessor)
    value = double(accessor) - 1;
  else
    value = accessor;
  end
end
%=============================================================================
function src = unmarkfn(fn)
  % Accept a render function as a plain JavaScript string or a d3.fn-marked
  % value; store the bare source.
  s = char(fn);
  if startsWith(s, '@js:')
    src = s(5:end);
  else
    src = s;
  end
end
%=============================================================================
function fcn = validateFcn(fcn)
  if ~isempty(fcn) && ~isa(fcn, 'function_handle')
    error('d3:callback', 'The callback must be a function handle or [].');
  end
end
%=============================================================================
function dispatchPoint(fcn, info)
  if isempty(fcn)
    return
  end
  fcn(info);
end
%=============================================================================
