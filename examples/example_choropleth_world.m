%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the d3 module for Nelson.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
% A world map colored by a value per country.
names = {'United States', 'Brazil', 'France', 'Germany', 'India', 'China', 'Australia'};
values = [21 14 27 38 7 50 12];
c = d3.choropleth(names, values).title('Index by country');
c.show();
%=============================================================================
