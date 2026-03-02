
event_inherited();

title = "Refill na Nave";
desc = "Recupere uma quantidade de oxigenio a cada estagio";
value =			[.05,	.1, .15,	.2, .3,		.35,	 .4,	.5]
level_price =	[35,	55, 65,	80, 100,	120,	140,	180]
level_max = array_length(value) - 1;
struct = global.ship;
struct_var = "refill";
percent = true;
frame = s_ship_refil;