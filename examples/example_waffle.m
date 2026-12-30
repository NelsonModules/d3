%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the d3 module for Nelson.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
% A waffle chart of category shares (100 cells).
d3.waffle({'Solar','Wind','Hydro','Gas'}, [42 28 18 12]).title('Energy mix').show();
%=============================================================================
