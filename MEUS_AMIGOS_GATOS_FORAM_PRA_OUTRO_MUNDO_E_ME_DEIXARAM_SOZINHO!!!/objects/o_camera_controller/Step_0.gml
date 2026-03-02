
if(global.shake > .5){
	
	global.shake *= .9;
}else global.shake = 0;

global.shake = clamp(global.shake, 0, global.max_shake);

var _s = global.shake + (global.laser_shake * !global.pause);

shake_x = random_range(-_s, _s);
shake_y = random_range(-_s, _s);

var _wid = BW / 2
var _hei = BH / 2

x = clamp(x, _wid, room_width - _wid);
y = clamp(y, _hei, room_height - _hei);

camera_set_view_pos(camera, x - _wid + shake_x, y - _hei + shake_y);
camera_set_view_size(camera, BW, BH);
