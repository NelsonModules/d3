%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the d3 module for Nelson.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
% A timeline / Gantt chart of tasks with start and end.
tasks = struct('name', {'Design','Build','Test','Ship'}, 'start', {0 3 7 10}, 'end', {4 8 11 12});
d3.timeline(tasks).title('Project').xlabel('week').show();
%=============================================================================
