%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the d3 module for Nelson.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
% Word cloud (needs the d3-cloud add-on).
words = {'Nelson','matrix','plot','solve','signal','fft','chart','data','vector','model','mesh','grid','loop','fit','ode','gui','web','svg','d3','live'};
sizes = [40 28 22 20 18 16 24 30 19 17 15 14 13 12 11 21 23 26 34 18];
d3.wordcloud(words, sizes).title('Keywords').show();
%=============================================================================
