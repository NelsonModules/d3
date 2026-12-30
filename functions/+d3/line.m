%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the d3 module for Nelson.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
% Generated from the family registry by d3.buildfactories. Do not edit by hand;
% edit private/families.m and the render template instead.
% c = d3.line(y)
% c = d3.line(x, Y)
% c = d3.line(x, Y, 'Names', {...})
%   Line chart over a numeric or category x axis.
%   Options after the data are set in Nelson, e.g. 'Title', 'Color', 'Width'.
function c = line(varargin)
  c = makechart('line', varargin);
end
%=============================================================================