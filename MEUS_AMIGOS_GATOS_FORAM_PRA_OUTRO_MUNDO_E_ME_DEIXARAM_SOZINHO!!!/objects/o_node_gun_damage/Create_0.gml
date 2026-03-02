
event_inherited();

title = "Dano do Laser";
desc = "Aumente o dano por segundo da sua arma";
value =			[1.2,	1.5	, 1.7	, 2	, 2.5	, 2.8	, 3,	3.5, 4,		4.5, 5,		6,		7];
level_price =	[5	,	11	, 18	, 30, 50	, 60	, 70,	75, 90,	110, 140,	160,	190];
level_max = array_length(value) - 1;
struct = global.gun;
struct_var = "damage";

frame = s_gun_damage;