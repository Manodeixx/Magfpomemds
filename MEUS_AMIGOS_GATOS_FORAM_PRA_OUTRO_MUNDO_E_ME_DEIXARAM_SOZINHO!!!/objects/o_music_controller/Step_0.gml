
if(room == r_menu){
	
	if(!audio_is_playing(msc_menu)) audio_play_sound(msc_menu, 100, true);
	if(audio_is_playing(msc_game)) audio_stop_sound(msc_game);
	if(audio_is_playing(msc_lobby)) audio_stop_sound(msc_lobby);
	if(audio_is_playing(msc_final)) audio_stop_sound(msc_final);
}


if(room == r_credits || room == r_final_credits){
	
	if(audio_is_playing(msc_menu)) audio_stop_sound(msc_menu);
	if(audio_is_playing(msc_game)) audio_stop_sound(msc_game);
	if(audio_is_playing(msc_lobby)) audio_stop_sound(msc_lobby);
	if(!audio_is_playing(msc_final))  audio_play_sound(msc_final, 100, true);
}


if(room == r_space){
	
	if(audio_is_playing(msc_menu)) audio_stop_sound(msc_menu);
	if(!audio_is_playing(msc_game)) audio_play_sound(msc_game, 100, true);
	if(audio_is_playing(msc_lobby)) audio_stop_sound(msc_lobby);
	if(audio_is_playing(msc_final)) audio_stop_sound(msc_final);
}

if(room == r_planet){
	
	if(audio_is_playing(msc_menu)) audio_stop_sound(msc_menu);
	if(audio_is_playing(msc_game)) audio_stop_sound(msc_game);
	if(!audio_is_playing(msc_lobby)) audio_play_sound(msc_lobby, 100, true);
	if(audio_is_playing(msc_final)) audio_stop_sound(msc_final);
}