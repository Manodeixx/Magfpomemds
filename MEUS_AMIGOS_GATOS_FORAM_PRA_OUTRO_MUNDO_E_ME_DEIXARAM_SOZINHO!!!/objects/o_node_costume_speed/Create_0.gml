
event_inherited();

title = "Velocidade do Jetpack";
desc = "Aumente a sua velocidade de movimento";
value =			[1.1,	1.2,	1.4,	1.8, 2,		2.5, 3,		3.5, 4];
level_price =	[8,		13,		30,		55,	 67,	90, 120,	130, 170]; 
level_max = array_length(value) - 1;
struct = global.player;
struct_var = "move_speed";
percent = true;
frame = s_suit_speed;