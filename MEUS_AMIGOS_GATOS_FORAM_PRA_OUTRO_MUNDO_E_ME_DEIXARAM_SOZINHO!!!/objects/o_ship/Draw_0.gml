
// --- DRAW
y = ystart + dsin(global.time * .2) * 8;
image_angle = 65 + dcos(global.time * .3) * 7;

if(room == r_space){
	
	// --- RAYCAST
	var _width = point_distance(x_laser_01, y_laser_01, line.x, line.y);
	var _spr = s_laser;
	var _spr_width = sprite_get_width(_spr);
	var _spr_height = sprite_get_height(_spr);

	draw_sprite_ext(_spr, 0, x_laser_01, y_laser_01, (_width / _spr_width) * laser_width, laser_height / _spr_height, laser_angle, c_white, 1);
}


draw_self();
