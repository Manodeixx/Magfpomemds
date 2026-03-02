
event_inherited();

title = "Distancia da Nave";
desc = "Aumente a distancia do Laser da sua Nave";
value =			[.3, .7,	1,		1.3,		1.5,		1.7,	2, 2.3, 2.5,	3]
level_price =	[15, 30,	50,	60,	70,	85, 90, 110, 130,	150]
level_max = array_length(value) - 1;
struct = global.ship;
struct_var = "width";
percent = true;
frame = s_ship_beam_size;