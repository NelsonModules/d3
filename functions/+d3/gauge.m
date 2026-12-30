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
% c = d3.gauge(value)
% c = d3.gauge(value, max)
% c = d3.gauge(value, min, max)
%   Gauge dial for a single value.
%   Options after the data are set in Nelson, e.g. 'Title', 'Color', 'Width'.
function c = gauge(varargin)
  c = makechart('gauge', varargin);
end
%=============================================================================