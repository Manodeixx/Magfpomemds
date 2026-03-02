
// --- LIFE
life = max_life;

// --- RESPAWN
max_margin = 32;
margin = 0;
	
// --- DRAW
max_shake = 2;
shake = 0;
alpha = 1;

flash = 0;

healthbar = false;

color = #ffffff;

// --- PARTICLES
amount = 20;
particle_break = s_particle_asteroid_cookie_cat;

// --- CASH
pos_int_life = life - 1;
coin = o_cookie_cat_coin;

// --- FUNC
init = function(){
	
	// --- MOVEMENT
	spd = random_range(0.08, .5);
	dir = point_direction(x, y, BW / 2, BH / 2) + random_range(-30, 30);
	
	hsp = lengthdir_x(spd, dir);
	vsp = lengthdir_y(spd, dir);
	
	dir_knock = 0;
	spd_knock = 0;
	fric_knock = .97;
	
	// --- DRAW
	go_scale = choose(-1, 1);
	xscale = go_scale;
	yscale = 1;
	
	angle = random(360);
	angle_spd = random_range(0.08, .5);
}

respawn = function(){
	
	// --- RESPAWNING
	var _h = choose(false, true);
	var _x = _h ? irandom_range(-margin, BW + margin) : choose(-margin, BW + margin);
	var _y = !_h ? irandom_range(-margin, BH + margin) : choose(-margin, BH + margin);
	alpha = 0;
	x = _x;
	y = _y;
}

taking_damage = function(_dmg, _len, _dir){
	
	if(!audio_is_playing(snd_asteroid)){
			
		audio_play_sound(snd_asteroid, 100, false,,, random_range(.7, 1.3));
	}
	
	// --- LIFE
	life -= _dmg;
	healthbar = true;
	
	hsp += lengthdir_x(_len, _dir);
	vsp += lengthdir_y(_len, _dir);
	
	// --- DRAW
	taking = true;
	
	var _p = instance_create_layer(x, y, "PARTICLE", o_particle_asteroid_breaking);
	_p.sprite_index = particle_break;
	_p.color = color;
}

init();