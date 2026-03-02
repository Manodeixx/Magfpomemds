
PAUSE

var _left = keyboard_check(ord("A"));
var _right = keyboard_check(ord("D"));
var _down = keyboard_check(ord("S"));
var _up = keyboard_check(ord("W"));

var _movex = (_right - _left);
var _movey = (_down - _up);
var _any = (_movex != 0) || (_movey != 0); 

switch(state){
	
	case player_states.ground:{
		
		max_fric_in = .35;
		fric_out = .35;
		max_spd = 2.5;
		
		break;
	}
	
	case player_states.air:{
		
		max_spd = 2 * global.player.move_speed;
		max_fric_in = .08;
		fric_out = .04;
		
		particle_jet -= particle_jet_spd;
				
		if(particle_jet < 0){
		
			var _x_01 = x - 6 + random_range(-3, 3);
			var _x_02 = x + 6 + random_range(-3, 3);
		
			var _y_01 = y - 9 + random_range(-3, 3);
			var _y_02 = y - 9 + random_range(-3, 3);
	
			var _spd = spd / 10;
	
			with(instance_create_layer(_x_01, _y_01, "PARTICLE", o_particle_smoke)){
			
				momentum_dir = other.dir + 180;
				momentum_spd = _spd;
			};
	
			with(instance_create_layer(_x_02, _y_02, "PARTICLE", o_particle_smoke)){
			
				momentum_dir = other.dir + 180;
				momentum_spd = _spd;
			};
		
			particle_jet = 2;
		}

		// --- RAYCAST
		var _gun_dir = point_direction(x, y, device_mouse_x_to_gui(0), device_mouse_y_to_gui(0));

		if(!dead) gun_angle = lerp_dir(gun_angle, _gun_dir, gun_fric * global.gun.control);
		gun_x = x + lengthdir_x(gun_len, gun_angle);
		gun_y = y + lengthdir_y(gun_len, gun_angle);

		var _max_dist = 64 * global.gun.width;
		margin_laser = 25;
		margin_core = margin_laser;

		x_core = gun_x + lengthdir_x(margin_core, gun_angle);
		y_core = gun_y + lengthdir_y(margin_core, gun_angle);
		x_laser_01 = gun_x + lengthdir_x(margin_laser, gun_angle);
		y_laser_01 = gun_y + lengthdir_y(margin_laser, gun_angle);
		x_laser_02 = gun_x + lengthdir_x(_max_dist, gun_angle);
		y_laser_02 = gun_y + lengthdir_y(_max_dist, gun_angle);

		if(global.mouse_left && !dead){
		
			if(!audio_is_playing(snd_laser)){
				
				audio_play_sound(snd_laser, 100, false,,, 1.2);
			}
			
			// --- GUN
			line = raycast_precise(x_laser_01, y_laser_01, x_laser_02, y_laser_02, par_asteroid);
			gun_fric = lerp(gun_fric, .01, .1);
	
			dir_knock = gun_angle + 180;
			spd_knock = max_spd_knock;
	
			// -- HIT
			if(line.hit && instance_exists(line.inst)){
		
				var _a = line.inst;
				_a.taking_damage(damage, knockback, gun_angle);
			}
	
			// --- EFFECTS
			laser_width = lerp(laser_width, 1, .2);
			laser_height = lerp(laser_height, 15, .025);
	
			core_scale = lerp(core_scale, 1, .05);
	
			var _margin = 5;
			var _c = instance_create_depth(line.x, line.y, depth - 1, o_particle_circle);
			_c.xoff = random_range(-_margin, _margin);
			_c.yoff = random_range(-_margin, _margin);
			_c.inst = id;
	
			if(particle_line-- < 0){
		
				instance_create_depth(x_core, y_core, depth -1, o_particle_line);
		
				particle_line = 1;
			}
		}else{
			
			if(audio_is_playing(snd_laser)){
				
				audio_stop_sound(snd_laser);
			}
			
			// --- GUN
			spd_knock = 0;
			gun_fric = lerp(gun_fric, .1, .1);
	
			// --- EFFECTS
			laser_width = lerp(laser_width, 0, .05);
			laser_height = lerp(laser_height, 0, .1);
	
			core_scale = lerp(core_scale, 0, .1);
		}

		global.laser_shake = laser_width;
			
		// --- OXYGEM
		oxygen_sustance--;
		if(!win && global.in_space_tutorial && oxygen_sustance <= 0) global.oxygen_time = max(global.oxygen_time - oxygen_spend, 0);

		if(global.oxygen_time <= 0){
	
			if(!dead){
				
				audio_play_sound(snd_glass_break, 100, false,,, random_range(.8, 1.2));
				
				repeat(8){
			
					instance_create_layer(oxygen_x + random_range(-12, 12), oxygen_y + 8 + random_range(-80, 80), "PARTICLE_GUI", o_particle_gui_glass);
				}
		
				sleep(30);
		
				global.shake += 8;
				
				dead = true;
		
				repeat(4){
			
					with(instance_create_depth(x + head_x + random_range(-12, 12), y + head_y + random_range(-12, 12), depth - 1, o_particle_glass)){
				
						momentum_spd = other.spd * 0.2;	
						momentum_dir = other.dir; 
					};
				}
		
				deathtime = 120;
			}
			
			if(deathtime-- < 0){
	
				o_controller.finish = true;
			}
		}

		// --- FINISH
		if(instance_number(par_asteroid) <= 0){
	
			if(!win){
		
				audio_play_sound(snd_confetti, 100, false,,, random_range(.8, 1.2));
				repeat(200){
			
					instance_create_layer(-7, BH + 9, "PARTICLE_GUI", o_particle_gui_confetti);
					var _c = instance_create_layer(BW + 7, BH + 9, "PARTICLE_GUI", o_particle_gui_confetti);
					_c.dir = random_range(90, 180);
					_c.hsp = lengthdir_x(_c.spd, _c.dir);
					_c.vsp = lengthdir_y(_c.spd, _c.dir);
				}
		
				win = true;
		
				o_controller.finish = true;
				deathtime = 120;
			}
	
			if(deathtime-- < 0){
				
				if(trans){
					
					audio_play_sound(snd_ship_sfx, 100, false,,, random_range(.8, 1.2));
					create_transition(room, true);
					trans = false;
				}
			}
		}
			
		break;
	}
}

if(_any && !dead){
	
	var _pos_dir = point_direction(0, 0, _right - _left, _down - _up);
	
	if(dir != _pos_dir){
		
		fric_in = 0;
	}
	
	dir = _pos_dir;
	spd = max_spd;
	particle_jet_spd = lerp(particle_jet_spd, max_spd, .1);
	
	fric_in = lerp(fric_in, max_fric_in, .1);
	fric = fric_in;
	
	if(state == player_states.air){
		
		tail_x = lerp(tail_x, -lengthdir_x(tail_len, dir), tail_fric);
		tail_y = lerp(tail_y, -lengthdir_y(tail_len, dir), tail_fric);
	
		tail_angle = lerp_dir(tail_angle, dir + 180, tail_fric);
		
		paw_x = lerp(paw_x, -lengthdir_x(paw_len, dir), paw_fric);
		paw_y = lerp(paw_y, -lengthdir_y(paw_len, dir), paw_fric);
	
		jet_x = lerp(jet_x, -lengthdir_x(jet_len, dir), jet_fric);
		jet_y = lerp(jet_y, -lengthdir_y(jet_len, dir), jet_fric);
	
		head_x = lerp(head_x, lengthdir_x(head_len, dir), head_fric);
		head_y = lerp(head_y, lengthdir_y(head_len, dir), head_fric);
	}else{
		
		if(!audio_is_playing(snd_foot)) audio_play_sound(snd_foot, 100, false,,, random_range(.8, 1.2));
		tail_angle = lerp_dir(tail_angle, dir + 180, tail_fric * .25);
		tail_angle = clamp(tail_angle, 20, 160);
		
		var _time = global.time * 2;
		pos_y = -abs(dsin(_time) * 5)
		angle = dcos((_time)) * 10;
		
		hand_y = -abs(dsin(_time) * 2)
		
		paw_01_y = -abs(dsin(_time * .9) * 3)
		paw_02_y = -abs(dcos(_time * .9) * 3)
	}
}else{
	
	if(state == player_states.ground){
		
		angle = lerp(angle, 0, .15);
		
		pos_y = lerp(pos_y, 0, .15)
		
		hand_y = lerp(hand_y, 0, .15)
		
		paw_01_y = lerp(paw_01_y, 0, .15)
		paw_02_y = lerp(paw_02_y, 0, .15)
	}
	
	fric_in = 0;
	spd = 0;
	particle_jet_spd = lerp(particle_jet_spd, 0, .1);
	
	fric = fric_out;
}

hsp = lerp(hsp, lengthdir_x(spd, dir), fric * global.player.speed_fric);
vsp = lerp(vsp, lengthdir_y(spd, dir), fric * global.player.speed_fric);

hsp_knock = lerp(hsp_knock, lengthdir_x(spd_knock, dir_knock), fric_knock * global.gun.control);
vsp_knock = lerp(vsp_knock, lengthdir_y(spd_knock, dir_knock), fric_knock * global.gun.control);

if(mouse_x != x) gun_face = sign(mouse_x - x);

