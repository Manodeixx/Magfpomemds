
// --- STATE
enum player_states {
	
	ground,
	air,
}

state = room == r_planet ? player_states.ground : player_states.air;

// --- MOVEMENT
dir = 0;

spd = 0;

hsp = 0;
vsp = 0;

dir_knock = 0;

spd_knock = 0;
max_spd_knock = 1;

hsp_knock = 0;
vsp_knock = 0;

fric = 0;
fric_in = 0;
fric_out = .04;

max_fric_in = .08;

fric_knock = .04;

// --- WIN
win = false
trans = true;

// --- DEAD
dead = false;
deathtime = 120;
// -- JET
particle_jet = 3;
particle_jet_spd = 0;

// --- GUN
damage_per_second = global.gun.damage;
damage = damage_per_second / 60;
knockback = .005 * global.gun.damage;
gun_fric = .1;

// --- OXYGEN
//oxygen_per_second = 1;
oxygen_spend = 1;
oxygen_x = BW - 32;
oxygen_y = 0;
oxygen_sustance = 30;

// --- DRAW
pos_y = 0;
angle = 0;
hand_y = 0;
paw_01_y = 0;
paw_02_y = 0;
// -- PAW
paw_x = 0;
paw_y = 0;
paw_len = 11;
paw_fric = .03;

// -- TAIL
tail_x = 0;
tail_y = 0;
tail_len = 0;
tail_fric = .05;
tail_angle = 90;
tail_index = 0;

// -- JET
jet_x = 0;
jet_y = 0;
jet_len = 3;
jet_fric = .1;

// -- HEAD
head_x = 0;
head_y = 0;
head_len = 12;
head_fric = .05;

// -- GUN
gun_len = 24;
gun_angle = 0;
gun_face = 1;
gun_x = 0;
gun_y = 0;

x_core = 0;
y_core = 0;
x_laser_01 = 0;
y_laser_01 = 0;
x_laser_02 = 0;
y_laser_02 = 0;

// -- LASER
line = {hit: false, x: x, y: y, inst: noone};
laser_width = 0;
laser_height = 0;
core_scale = 0;
particle_line = 0;