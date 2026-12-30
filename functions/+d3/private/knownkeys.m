%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the d3 module for Nelson.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
% keys = knownkeys()
%   Lowercased names of the Name/Value options every factory accepts after its
%   positional data arguments. They map to the chart fluent methods, so a factory
%   call stays pure Nelson. Used to split positional data from the option tail.
function keys = knownkeys()
  keys = {'title', 'subtitle', 'color', 'colors', 'width', 'height', 'size', ...
    'margin', 'names', 'theme', 'library', 'x', 'y', 'series', 'label', ...
    'xlabel', 'ylabel', 'scalex', 'scaley', 'domainx', 'domainy', 'grid', ...
    'legend', 'onready'};
end
%=============================================================================
