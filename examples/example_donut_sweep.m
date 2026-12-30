%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the d3 module for Nelson.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
% A donut whose slices sweep in on load (a D3 arc-angle transition).
c = d3.donut({'Solar','Wind','Hydro','Gas','Coal'}, [28 22 15 20 15]);
c.title('Energy mix');
c.color('set2');
c.animate(1100);
c.show();
%=============================================================================
