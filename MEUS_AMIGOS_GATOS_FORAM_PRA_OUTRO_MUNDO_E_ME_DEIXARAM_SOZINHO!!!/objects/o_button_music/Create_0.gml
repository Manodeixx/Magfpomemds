
// --- TEXT
str = "";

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
color = c_white;
hover_color = c_white;

angle_multiply = .7;

wait_color = 0;
add_y = -10;
fric_alpha = .08;
button_x = false;
// --- FUNCTION
hover = function(){
	
	angle.x = 25 * angle_multiply;
	audio_play_sound(snd_hover, 100, false);
	
	image_blend = hover_color;
}

effect = function(){
	
	// --- BUTTON EFFECT
	button_y.x = 4;
	audio_play_sound(snd_click_button, 100, false);
	
	angle.x = choose(-10, 10) * angle_multiply;;
	wait_color = 6;
}

clicked = function(){
	
	effect();
	button_x = !button_x;
	
	audio_group_set_gain(gp_musics, button_x ? 0 : 1);
}

depth = -6000;