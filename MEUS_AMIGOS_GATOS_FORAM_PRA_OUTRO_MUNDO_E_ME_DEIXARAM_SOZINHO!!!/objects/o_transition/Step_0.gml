
if(in){
	
	pos_x = lerp(pos_x, BW / 2 + 32, .2);
	x = lerp(x, pos_x, fric);
	
	if(x == clamp(x, pos_x - 2, pos_x + 2)){
		
		if(show_stage && !pass_room){
			
			if(!pass){
				global.stage++;
				pass = true;
				o_controller.init_stage();
			}
		}else{
			
			if(!show_stage){
				
				if(level){
					o_controller.init_level();
					global.stage = 1;
				}
			}
			
			global.pause = false;
			
			if(global.stage >= 4){
				
				room_goto(r_final_credits);
			}else{
				
				room_goto(go_room);
			}
			
			audio_play_sound(snd_transition, 100, false,,, 1);
			in = false;
		}
	}
}else{
	
	image_xscale = -1;
	
	pos_x = lerp(pos_x, BW + BW / 2 + 128, .2);
	x = lerp(x, pos_x, fric);
	if(x == clamp(x, pos_x - 2, pos_x + 2)){
		
		instance_destroy();
	}
}