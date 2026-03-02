
repeat(amount){
	
	var _p = instance_create_layer(x, y, "PARTICLE_UP", o_particle_asteroid_break);
	_p.sprite_index = particle_break;
}

repeat(8){
	
	instance_create_layer(x, y, "PARTICLE_UP", o_particle_asteroid_line);
}

repeat(3){
	
	instance_create_layer(x, y, "CASH", coin);
}

global.shake += 3;
audio_play_sound(snd_explosion, 100, false,,, random_range(.8, 1.2));