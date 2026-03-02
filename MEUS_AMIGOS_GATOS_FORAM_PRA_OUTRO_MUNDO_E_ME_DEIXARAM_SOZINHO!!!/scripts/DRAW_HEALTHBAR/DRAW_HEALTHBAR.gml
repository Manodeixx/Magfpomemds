function draw_health(_x = x, _y = y, _width = 32, _value, _max_value, _alpha = 1){
	health_wid = _width;
	health_value = _value;
	health_max_value = _max_value;
	alpha = _alpha;
	draw_perspective(_x, _y, 1, 1, 0, 0, 0, function(){
		
		var _spr = s_healthbar;
		var _spr_wid = sprite_get_width(_spr);
		var _x = -health_wid / 2
		var _xsc = health_wid / _spr_wid;
		var _y = 1;
		var _ysc = 1;
		draw_sprite_ext(_spr, 0, _x, _y, _xsc, _ysc, 0, c_white, alpha);
		var _spr = s_healthbar_inside;
		draw_sprite_ext(_spr, 0, _x, _y, _xsc * (health_value / health_max_value), _ysc, 0, c_white, alpha);
	});
}