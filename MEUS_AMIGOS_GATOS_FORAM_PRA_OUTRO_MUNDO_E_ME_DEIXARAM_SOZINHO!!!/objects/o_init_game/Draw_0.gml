
draw_set_color(c_black);
draw_set_alpha(black_alpha);
draw_rectangle(0, 0, BW, BH, false);
draw_set_alpha(1);
draw_set_color(c_white);

var _x = BW / 2;
var _y = BH / 2 - (16 * (1 - alpha)) + (16 * (1 - black_alpha));
draw_sprite_ext(s_loopcap_pixel_logo, 0, _x, _y, 1, 1, 0, c_white, alpha);

draw_set_alpha(alpha);
draw_set_halign(fa_center);
draw_set_valign(fa_center);
draw_text_shadow(_x, _y + sprite_get_height(s_loopcap_pixel_logo) / 2 + 16, "Um jogo por [wave]LoopCap[/wave]", 1, 1, 0);
draw_set_halign(-1);
draw_set_valign(-1);
draw_set_alpha(1);

if(wait_delay-- < 0){
	
	if(wait-- < 0){
		spd = .02;
		alpha = max(0, alpha - spd);
		spd = .01;
		black_alpha = max(0, black_alpha - spd);
		
		if(!audio_is_playing(snd_space_ambience)){
				
			audio_play_sound(snd_space_ambience, 100, true);
		}
		
		if(black_alpha <= 0){
			
			
			var _str_len = string_length(texts[str_index]);
	
			index += .3;
		
			if(index >= _str_len){
		
				index = _str_len;
		
				if(wait_str-- < 0){
			
					if(str_index >= array_length(texts) - 1){
						
						if(step){
							step = false;
							create_transition(r_menu);
						}
					}else{
						
						index = 0;
						wait_str = 60;
						str_index++;
					}
				}
			}
			len = pos_str;
			pos_str = string_copy(texts[str_index], 0, index);
			
			if(pos_str != len){
				
				audio_stop_sound(snd_typewriter);
				audio_play_sound(snd_typewriter, 100, false,,, .8);
				len = pos_str;
			}
			
			draw_set_halign(fa_center);
			draw_set_valign(fa_center);
	
			draw_text_shadow(_x, _y, pos_str, 1, 1, 0);
	
			draw_set_halign(-1);
			draw_set_valign(-1);
		}
	}else{
		
		spd = .02;
		alpha = min(1, alpha + spd);
	}
}