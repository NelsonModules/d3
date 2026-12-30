%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the d3 module for Nelson.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
% Bump chart: rankings of several series over periods.
names = {'Alpha','Bravo','Charlie','Delta','Echo'};
M = [10 14 12 18 20; 12 11 15 13 16; 8 13 14 12 11; 15 16 10 9 14; 6 7 9 11 13];
d3.bump(M, names, {'2021','2022','2023','2024','2025'}).title('Rankings').show();
%=============================================================================
