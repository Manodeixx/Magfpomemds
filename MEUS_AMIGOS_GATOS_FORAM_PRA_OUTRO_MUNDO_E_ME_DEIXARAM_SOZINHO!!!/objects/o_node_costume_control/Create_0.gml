
event_inherited();

title = "Aceleracao no espaco";
desc = "Aumente o controle do Traje Espacial";
value =			[1.2,	1.5,	2,  2.5, 3,		3.4,	4]
level_price =	[7,		20,		40, 60, 80,	110,	140]	
level_max = array_length(value) - 1;
struct = global.player;
struct_var = "speed_fric";
percent = true;
frame = s_suit_aceleration;