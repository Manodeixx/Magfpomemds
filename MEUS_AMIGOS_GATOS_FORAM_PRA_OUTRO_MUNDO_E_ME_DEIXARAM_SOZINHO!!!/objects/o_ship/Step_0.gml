
PAUSE

if(particle_fire-- < 0){
	
	repeat(3){
		
		var _m_dir = 270 + random_range(-135, 135);
		
		var _margin = random_range(-6, 6);
		var _x_len = (sprite_height / 2) + _margin;
		var _y_len = ((sprite_width - 8) / 2) + _margin;
		var _dir = image_angle + random_range(-3, 3);
		
		with(instance_create_layer(x - lengthdir_x(_x_len, _dir), y - lengthdir_y(_y_len, _dir), "PARTICLE", o_particle_smoke)){
		
			momentum_dir = _m_dir;
			momentum_spd = random_range(1, 1.5);
		}
	}
}

if(room == r_space){
	
	if(!instance_exists(save_inst)){
	
		if(instance_exists(par_asteroid)){
		
			var _nea = instance_nearest(x, y, par_asteroid);
			inst = _nea;
			save_inst = inst;
			laser_width = 0;
			laser_height = 0;
			//laser_angle = point_direction(x, y, inst.x, inst.y);
		}else inst = false;
	}
	
	var _max_dist = 128 * global.ship.width;


	x_laser_01 = x;
	y_laser_01 = y;
	x_laser_02 = x + lengthdir_x(_max_dist, laser_angle);
	y_laser_02 = y + lengthdir_y(_max_dist, laser_angle);
	
	if(instance_exists(inst)) laser_angle = lerp_dir(laser_angle, point_direction(x, y, inst.x, inst.y), .1);
	
	if(instance_exists(inst) && point_distance(x, y, inst.x, inst.y) < _max_dist && !o_player.dead){
		
		margin_laser = 25;
		margin_core = margin_laser;
	
		if(!instance_exists(save_inst)){
			save_inst = _nea;
			inst = save_inst;
		}
	
		line = raycast_precise(x_laser_01, y_laser_01, x_laser_02, y_laser_02, par_asteroid);
		laser_width = lerp(laser_width, 1, .2);
		laser_height = lerp(laser_height, 15, .025);
	
		// -- HIT
		if(line.hit && instance_exists(line.inst)){
		
			var _a = line.inst;
			_a.taking_damage(damage, knockback, laser_angle);
		}
	
		var _margin = 5;
		var _c = instance_create_depth(line.x, line.y, depth - 1, o_particle_circle);
		_c.xoff = random_range(-_margin, _margin);
		_c.yoff = random_range(-_margin, _margin);
		_c.inst = id;
	}else{
	
		laser_width = lerp(laser_width, 0, .05);
		laser_height = lerp(laser_height, 0, .1);
		save_inst = noone;
		inst = false;
	}
}