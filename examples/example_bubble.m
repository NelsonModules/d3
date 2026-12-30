%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the d3 module for Nelson.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
% Bubble chart (one-level circle pack).
names = {'JS','Python','Rust','Go','C','Java','Ruby','PHP','Swift','Kotlin','Lua','Nim'};
d3.bubble(names, [95 88 60 55 70 80 40 45 50 42 20 15]).title('Languages').show();
%=============================================================================
