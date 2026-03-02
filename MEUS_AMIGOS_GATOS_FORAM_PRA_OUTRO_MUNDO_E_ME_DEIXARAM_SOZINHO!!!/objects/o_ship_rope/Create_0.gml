/// CONFIG

ship = o_ship;
player = o_player;

segment_count = 40;
max_length = 480;
solver_iterations = 4;

spiral_turns = 2.5;
spiral_radius = 40;

/// INTERNAL

_segment_length = 0;
_points = [];

_recalculate_segment_length();
_initialize_spiral();