%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the d3 module for Nelson.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
% Scatterplot matrix (SPLOM) across dimensions.
dims = {'a','b','c','d'}; R = 60; M = zeros(R,4); grp = zeros(1,R);
for k = 1:R
  g = 1 + mod(k,3);
  M(k,:) = [g+randn()*0.4, g*2+randn()*0.5, 5-g+randn()*0.4, g+randn()*0.6];
  grp(k) = g;
end
d3.splom(M, dims, grp).title('SPLOM').show();
%=============================================================================
