
// --- TEXT
title = "Controle da arma";
desc = "Aumente a facilidade de movimentacao da arma"; 

value = [1.2, 1.5, 2, 2.5, 3];
pos_value = 0;
struct = global.gun;
struct_var = "control"
frame = s_gun_control;
flash = 0;
draw = function(_x, _y){
	
	draw_sprite_ext(sprite_index, 0, _x, _y + button_y.x, xscale.x, yscale.x, angle.x, image_blend, alpha);
	draw_sprite_ext(frame, 0, _x, _y + button_y.x, xscale.x, yscale.x, angle.x, image_blend, alpha);
	draw_text_shadow(_x, _y + 22 + button_y.x, $"{level}/{level_max}", 1, 1, angle.x);
	
	if(flash > 0){
		
		repeat(4){
			
			gpu_set_blendmode(bm_add);
			draw_sprite_ext(sprite_index, 0, _x, _y + button_y.x, xscale.x, yscale.x, angle.x, image_blend, alpha);
			gpu_set_blendmode(bm_normal);
		}
		
		flash -= .1;
	}
}
value_mod = function(){
		
	struct[$ struct_var] = pos_value;
}
percent = false;
name = object_get_name(object_index);

if(!variable_struct_exists(global.nodes_level, name)){
	
	global.nodes_level[$ name] = {
		
		level: 0,
	}
}

level = global.nodes_level[$ name].level;
level_max = 5;
level_price = [5, 10, 15, 20, 25];



// --- DRAW
xscale = new Vector2d(1, 0);
yscale = new Vector2d(1, 0);
angle = new Vector2d();

alpha = 1;
wait = 0;
scale = true;

button_y = new Vector2d();
base_y = 0;
going_y = 0;
hover_y = -4;

angle_multiply = .7;

book_angle = new Vector2d(0, 0);
book_y = new Vector2d(0, 0);
book_alpha = 1;
hover_time = 0;

// --- FUNCTION
hover = function(){
	
	audio_play_sound(snd_hover, 100, false);
	with(par_node){
		
		hover_time = -1;
	}
	
	book_angle = new Vector2d(choose(-15, 15), 0);
	book_y = new Vector2d(-8, 0);
	book_alpha = 1;
}

effect = function(){
	
	// --- BUTTON EFFECT
	button_y.x = 0;
	angle.x = choose(-10, 10);
	book_angle = new Vector2d(choose(-15, 15), 0);
	book_y = new Vector2d(-8, 0);
	flash = 1;
}

clicked = function(){
	audio_stop_sound(snd_upgrade_buy);
	audio_play_sound(snd_upgrade_buy, 100, false, 1.5);
	effect();
	global.cash[cash_type.cash].amount -= price;
	value_mod();
	level++;
	global.nodes_level[$ name].level++;
}

depth = -6000;