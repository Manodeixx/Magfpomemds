// Inherit the parent event
event_inherited();

int_y = -sprite_height + 20;

clicked = function(){
	global.init = true;
	global.pause = true;
	o_controller.init_level();
	create_transition(r_space, true);
		
	audio_play_sound(snd_ship_sfx, 100, false);
			
}

if(!audio_is_playing(snd_fire_ambience)){
				
	audio_play_sound(snd_fire_ambience, 100, true);
}
		
if(audio_is_playing(snd_space_ambience)){
	
	audio_stop_sound(snd_space_ambience);
}