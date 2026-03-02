
event_inherited();

title = "Dano da Nave";
desc = "Aumente o dano por segundo da sua nave";
value =			[.5,	.7,		1,	1.2, 1.5, 2,	2.5, 3,		4]
level_price =	[16,	25, 40,	50, 70, 90, 100,	115, 130]
level_max = array_length(value) - 1;
struct = global.ship;
struct_var = "damage";
frame = s_ship_damage;