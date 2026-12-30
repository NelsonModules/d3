%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the d3 module for Nelson.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
% A scatter of struct-array data addressed by field name, with a sized channel.
T = struct('gdp', {1 2 4 8 16}, 'life', {60 66 70 76 81}, 'pop', {5 12 30 80 200});
c = d3.scatter(T, 'x', 'gdp', 'y', 'life');
c.config('r', d3.fn('d => Math.sqrt(d.pop)'));
c.title('GDP vs life').xlabel('gdp').ylabel('life expectancy');
c.show();
%=============================================================================
