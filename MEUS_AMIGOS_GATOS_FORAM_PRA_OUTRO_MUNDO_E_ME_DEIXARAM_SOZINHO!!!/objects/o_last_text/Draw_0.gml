
if(wait-- < 0){
	var _str_len = string_length(texts[str_index]);
	
	index += .3;
		
	if(index >= _str_len){
		
		index = _str_len;
		
		if(pos_wait-- < 0){
			
			if(str_index >= array_length(texts) - 1){
				
			}else{
						
				index = 0;
				pos_wait = 60;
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
	
	draw_text_ext_shadow(x, y, pos_str, 12, 200, 1, 1, 0);
	
	draw_set_halign(-1);
	draw_set_valign(-1);
}