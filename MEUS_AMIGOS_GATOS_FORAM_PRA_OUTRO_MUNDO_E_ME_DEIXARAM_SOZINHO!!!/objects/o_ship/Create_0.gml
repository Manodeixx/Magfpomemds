
// --- PARTICLE
particle_fire = 1;

// --- ROPE
if(room == r_space) instance_create_layer(x, y, "SHIP_ROPE", o_ship_rope);

// --- RAY
line = {hit: false, x: x, y: y, inst: noone};
laser_width = 0;
laser_height = 0;
particle_line = 0;
laser_angle = 0;
damage_per_second = global.ship.damage;
damage = damage_per_second / 60;
knockback = .000;
save_inst = false;
inst = false;

if(audio_is_playing(snd_fire_ambience)){
				
	audio_stop_sound(snd_fire_ambience);
}

if(!audio_is_playing(snd_space_ambience)){
				
	audio_play_sound(snd_space_ambience, 100, true);
}
