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
% c = d3.heatmap(M)
% c = d3.heatmap(M, rows, cols)
%   Heatmap of a matrix with a sequential color scale.
%   Options after the data are set in Nelson, e.g. 'Title', 'Color', 'Width'.
function c = heatmap(varargin)
  c = makechart('heatmap', varargin);
end
%=============================================================================