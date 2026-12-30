%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the d3 module for Nelson.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
% Every bundled example builds a complete, self-contained HTML page. The example
% scripts call show() to display; here show() is rewritten to html() so the page
% (data, config, render template and the inlined library) is assembled without
% opening any display.
exdir = [modulepath('d3'), '/examples'];
entries = dir([exdir, '/example_*.m']);
assert_istrue(numel(entries) > 0);
for i = 1:numel(entries)
  src = fileread([exdir, '/', entries(i).name]);
  % GUI-only examples (a uifigure dashboard) need a display; they are verified
  % live, not in this headless build. Still checked for the index listing below.
  if ~isempty(strfind(src, 'uifigure'))
    continue
  end
  src = regexprep(src, 'show\(', 'html(');
  src = regexprep(src, 'drawnow\(\)', '[]');
  src = regexprep(src, 'sleep\([^)]*\)', '[]');
  src = regexprep(src, 'for frame = 1:\d+', 'for frame = 1:2');  % cap live loops
  try
    eval(src);
  catch e
    error('d3:example', 'Example %s failed: %s', entries(i).name, e.message);
  end
end
%=============================================================================
% Every example file is listed in examples/index.json, and vice versa.
idx = jsondecode(fileread([exdir, '/index.json']));
ex = idx.examples;
if iscell(ex)
  listed = cellfun(@(e) e.file, ex, 'UniformOutput', false);
else
  listed = {ex.file};
end
for i = 1:numel(entries)
  assert_istrue(any(strcmp(listed, entries(i).name)));
end
assert_isequal(numel(listed), numel(entries));
%=============================================================================
