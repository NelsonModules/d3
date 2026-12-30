%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the d3 module for Nelson.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
% Bars that grow from the baseline on load. The animation is a D3 transition that
% runs in the page, so it plays in an exported HTML file too.
c = d3.bar({'Jan','Feb','Mar','Apr','May','Jun'}, [18 24 15 31 27 35]);
c.title('Monthly sales');
c.ylabel('units');
c.color('tableau');
c.animate(900);
c.show();
%=============================================================================
