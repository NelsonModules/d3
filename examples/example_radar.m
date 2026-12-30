%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the d3 module for Nelson.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
% A radar (spider) chart comparing series across axes.
axes = {'Speed','Power','Range','Agility','Armor','Cost'};
M = [8 6 7 9 4 5; 5 9 6 4 8 7];
d3.radar(axes, M, {'Scout','Tank'}).title('Units').show();
%=============================================================================
