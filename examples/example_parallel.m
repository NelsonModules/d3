%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the d3 module for Nelson.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
% Parallel coordinates for multivariate rows.
dims = {'mpg','cyl','hp','wt','acc'}; R = 40; M = zeros(R, 5); grp = zeros(1, R);
for k = 1:R
  g = 1 + mod(k, 3);
  M(k, :) = [15+g*6+randn()*2, 2+g*2, 60+g*40+randn()*15, 1.5+g*0.6, 10+randn()*2];
  grp(k) = g;
end
d3.parallel(M, dims, grp).title('Parallel coordinates').show();
%=============================================================================
