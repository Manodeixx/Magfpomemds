
event_inherited();

title = "Tanque de Oxigenio";
desc = "Aumente a capacidade do Tanque de Oxigenio";
value =			[13,	17, 23,	 28,	35,	20,	 25,	30]
level_price =	[15,	30, 70, 90,	120, 140, 160, 200]
level_max = array_length(value) - 1;
struct = global.player;
struct_var = "oxygen_tank";
frame = s_suit_oxygen;