%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the d3 module for Nelson.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
% d3.buildfactories()
% d3.buildfactories(moduleDir)
%   Generate the public factory wrappers (functions/+d3/<name>.m) from the family
%   registry (see families). Each wrapper is a thin, uniform function that calls
%   the generic makechart. Run by builder.m so the wrappers stay in sync with the
%   registry; the generated files are committed, like loader.m.
function buildfactories(moduleDir)
  if nargin < 1 || isempty(moduleDir)
    moduleDir = fileparts(fileparts(fileparts(mfilename('fullpath'))));
  end
  outDir = [char(moduleDir), '/functions/+d3'];
  list = families();
  for k = 1:numel(list)
    f = list(k);
    writeTextFile([outDir, '/', f.name, '.m'], wrappertext(f));
  end
  fprintf('d3: generated %d factory wrappers in %s\n', numel(list), outDir);
end
%=============================================================================
function txt = wrappertext(f)
  L = {};
  L{end + 1} = '%=============================================================================';
  L{end + 1} = '% Copyright (c) 2016-present Allan CORNET (Nelson)';
  L{end + 1} = '%=============================================================================';
  L{end + 1} = '% This file is part of the d3 module for Nelson.';
  L{end + 1} = '%=============================================================================';
  L{end + 1} = '% LICENCE_BLOCK_BEGIN';
  L{end + 1} = '% SPDX-License-Identifier: LGPL-3.0-or-later';
  L{end + 1} = '% LICENCE_BLOCK_END';
  L{end + 1} = '%=============================================================================';
  L{end + 1} = '% Generated from the family registry by d3.buildfactories. Do not edit by hand;';
  L{end + 1} = '% edit private/families.m and the render template instead.';
  for j = 1:numel(f.usage)
    L{end + 1} = ['% ', f.usage{j}];
  end
  L{end + 1} = ['%   ', f.summary_en];
  L{end + 1} = '%   Options after the data are set in Nelson, e.g. ''Title'', ''Color'', ''Width''.';
  L{end + 1} = ['function c = ', f.name, '(varargin)'];
  L{end + 1} = ['  c = makechart(''', f.name, ''', varargin);'];
  L{end + 1} = 'end';
  L{end + 1} = '%=============================================================================';
  txt = strjoin(L, newline);
end
%=============================================================================
