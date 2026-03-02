
event_inherited();

title = "Distancia do Laser";
desc = "Aumente a distancia do Laser da sua arma"
value =			[1.1,	1.3,1.5,1.7,2., 2.5,	3,	4,	4.5,	5];
level_price	=	[6,		13,	20,	35,	55,	70,	90, 120, 145,	170];
level_max = array_length(value) - 1;
struct = global.gun;
struct_var = "width";
percent = true;
frame = s_gun_beam_size;