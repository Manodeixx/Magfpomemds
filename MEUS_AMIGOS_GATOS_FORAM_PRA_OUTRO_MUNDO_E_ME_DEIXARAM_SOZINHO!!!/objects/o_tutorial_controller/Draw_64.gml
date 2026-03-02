
if(wait-- < 0){
	
	if(wait_out-- < 0){
		
		alpha = lerp(alpha, go_in, .1);
		
		if(alpha <= 0 && tutorial == tutorial_2){
			
			tutorial = tutorial_2_2;
			init();
			wait = 60;
		}
	}
	
	var _len = array_length(tutorial);
	var _spacement = 12;
	var _x = 16;
	var _y = _spacement + -(64 * (1 - alpha));
	// BH - _spacement - (_len * _spacement) + 
	draw_set_alpha(.4);
	draw_set_color(c_black);
	draw_rectangle(0, _y - _spacement, BW, _y + _spacement + (_len * _spacement), false);
	draw_set_alpha(1);
	draw_set_color(c_white);
	
	draw_set_halign(fa_left);
	draw_set_valign(fa_center);
	draw_set_alpha(alpha);
	title_scale = lerp(title_scale, 1, .15);
	draw_text_shadow(_x, _y, tutorial_text, title_scale, title_scale, 0,,, title_color);

	for(var i = 0; i < _len; i++){
	
		if(is_array(tutorial[i])){
			
			draw_text_shadow(_x, _y + 12 + (i * _spacement), "- " + tutorial[i][0], text[i], text[i], 0,,, confirm[i] ? c_lime : c_white);
			text[i] = lerp(text[i], 1, .1);
			
			if(tutorial[i][1]()){
				
				if(!confirm[i]){
					
					audio_play_sound(snd_tutorial, 100, false,,, random_range(.8, 1.2));
					text[i] = 1.2;
				}
				
				confirm[i] = true;
			}
		}else{
			
			draw_text_shadow(_x, _y + 12 + (i * _spacement), "- " + tutorial[i], text[i], text[i], 0,,, c_white);
			confirm[i] = true;
		}
	}
	
	var _c = 0;
	var _len = array_length(confirm);
	for(var i = 0; i < _len; i++){
		
		if(confirm[i]) _c++;		
	}
	
	if(_c >= _len){
		
		if(go_in){
			
			wait_out = 60;
			
			if(!global.space_tutorial){
			
				global.space_tutorial = true;
			}else{
				
				global.in_space_tutorial = true;
			}
		}
		
		go_in = false;
	}

	draw_set_alpha(1);
	draw_set_halign(-1);
	draw_set_valign(-1);
}