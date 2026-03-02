
PAUSE

spd_timer--;

if(spd_timer < 0){
	
	max_spd += .1;
	dir_fric += .02;
	spd = lerp(spd, max_spd, .15);
	dir = lerp_dir(dir, point_direction(x, y, o_player.x, o_player.y), dir_fric);
	
	if(place_meeting(x, y, o_player)){
		
		if(global.cash[cash].unlock == false){
			global.cash[cash].unlock = true;
			o_controller.money_count();
		}
		
		if(global.frame_coin > 5){
			
			audio_stop_sound(snd_pickup);
			audio_play_sound(snd_pickup, 100, false,,, random_range(.8, 1.2));
			global.frame_coin = 0;
		}
		
		global.cash[cash].amount += value;
		instance_destroy();
	}
}else{
	
	spd = lerp(spd, 0, .08);
}

if(particle-- < 0){
	
	var _x = x + random_range(-4, 4);
	var _y = y + random_range(-4, 4);

	var _p = instance_create_layer(_x, _y, "CASH", o_particle_point);
	_p.spd = spd;
	_p.dir = dir;
	
	particle = 1;
}

x += lengthdir_x(spd, dir);
y += lengthdir_y(spd, dir);