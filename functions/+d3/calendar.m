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
% c = d3.calendar(values)
% c = d3.calendar(values, year)
%   Calendar heatmap of daily values.
%   Options after the data are set in Nelson, e.g. 'Title', 'Color', 'Width'.
function c = calendar(varargin)
  c = makechart('calendar', varargin);
end
%=============================================================================