
//draw_rectangle(0, 0, BW * (oxygen_time / oxygen_max_time), 16, false);

if(state == player_states.air && global.in_space_tutorial){
	
	oxygen_x = lerp(oxygen_x, BW - 32, .1);
	oxygen_y = BH / 2;
	spr_pipe = s_oxygen_bar_pipe;
	spr_pipe_height = sprite_get_height(spr_pipe);

	if(!win && !dead) instance_create_layer(oxygen_x + 7 + random_range(-10, 10), oxygen_y + random_range(-10, 10) - spr_pipe_height / 2 + 9, "PARTICLE_GUI", o_particle_oxygen_smoke);
	
	draw_perspective(oxygen_x, oxygen_y, 1, 1, 0, 0, 0, function(){
	
		draw_sprite(spr_pipe, 0, 0, spr_pipe_height / 2);
	
		var _spr_bg = s_oxygen_bar_bg;
		var _spr_bg_height = sprite_get_height(_spr_bg);
		var _margin = 8;
	
		draw_sprite(_spr_bg, 0, 0, _margin + _spr_bg_height / 2);
	
		var _spr_liquid = s_oxygen_bar_liquid;
		var _spr_liquid_height = sprite_get_height(_spr_liquid);
	
		draw_sprite_ext(_spr_liquid, 0, 0, _margin + _spr_liquid_height / 2, 1, 1 * (global.oxygen_time / global.oxygen_max_time), 0, c_white, 1);
	
		var _spr_frame = dead ? s_oxygen_bar_frame_broken : s_oxygen_bar_frame;
		var _spr_frame_height = sprite_get_height(_spr_frame);
	
		draw_sprite(_spr_frame, 0, 0, _margin + _spr_frame_height / 2);
	});
}else{
	oxygen_sustance = 30;
	oxygen_x = lerp(oxygen_x, BW + 64, .15);
}