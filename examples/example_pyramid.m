%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the d3 module for Nelson.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
% Population pyramid (diverging horizontal bars by age group and sex).
ages = {'0-9','10-19','20-29','30-39','40-49','50-59','60-69','70-79','80+'};
male = [52 58 61 63 59 54 42 28 12];
female = [49 55 60 64 61 57 46 33 18];
d3.pyramid(ages, male, female).title('Population pyramid').show();
%=============================================================================
