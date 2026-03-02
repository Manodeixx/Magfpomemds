
if(state == player_states.air){

	// --- PLAYER
	var _spr_tail = dead ? s_player_dead_tail : s_player_tail

	draw_sprite_ext(_spr_tail, tail_index, x, y, 1, 1, tail_angle, c_white, 1);

	var _paw_dist = 6;
	var _paw_marginy = 1;

	var _p_01_x = x + _paw_dist + paw_x;
	var _p_01_y = y - _paw_marginy + paw_y;

	var _p_02_x = x - _paw_dist + paw_x;
	var _p_02_y = y - _paw_marginy + paw_y;

	var _spr_paw = dead ? s_player_dead_paw_air : s_player_paw_air;

	draw_sprite_ext(_spr_paw, 0, _p_01_x, _p_01_y, 1, 1, 0, c_white, 1);
	draw_sprite_ext(_spr_paw, 0, _p_02_x, _p_02_y, 1, 1, 0, c_white, 1);

	var _j_x = x + jet_x;
	var _j_y = y - 9 + jet_y;

	draw_sprite_ext(s_player_jet, 0, _j_x, _j_y, 1, 1, 0, c_white, 1);

	var _spr_body = dead ? s_player_dead_body : s_player_body;

	draw_sprite_ext(_spr_body, 0, x, y, 1, 1, 0, c_white, 1);

	var _g_x = gun_x;
	var _g_y = gun_y;

	var _g_angle = gun_angle;

	var _spr_hand = dead ? s_player_dead_hand : s_player_hand;

	draw_sprite_ext(_spr_hand, 0, _g_x + lengthdir_x(6, gun_angle) - lengthdir_y(4 * gun_face, gun_angle), _g_y + lengthdir_x(4 * gun_face, gun_angle) + lengthdir_y(6, gun_angle), 1, gun_face, _g_angle, c_white, 1);

	draw_sprite_ext(s_laser_gun, 0, _g_x, _g_y, 1, gun_face, _g_angle, c_white, 1);

	draw_sprite_ext(_spr_hand, 0, _g_x - lengthdir_x(8, gun_angle) - lengthdir_y(4 * gun_face, gun_angle), _g_y + lengthdir_x(4 * gun_face, gun_angle) - lengthdir_y(8, gun_angle), 1, gun_face, _g_angle, c_white, 1);

	var _h_x = x + head_x;
	var _h_y = y + head_y;

	var _spr_head = dead ? s_player_dead_head : s_player_head;

	draw_sprite_ext(_spr_head, 0, _h_x, _h_y, 1, 1, 0, c_white, 1);

	var _spr_helmet = dead ? s_player_dead_head_helmet : s_player_head_helmet;

	draw_sprite_ext(_spr_helmet, 0, _h_x, _h_y, 1, 1, 0, c_white, 1);

	// --- RAYCAST
	var _width = point_distance(x_laser_01, y_laser_01, line.x, line.y);
	var _spr = s_laser;
	var _spr_width = sprite_get_width(_spr);
	var _spr_height = sprite_get_height(_spr);

	draw_sprite_ext(s_laser_core, 0, x_core, y_core, core_scale, core_scale, _g_angle, c_white, 1);
	draw_sprite_ext(_spr, 0, x_laser_01, y_laser_01, (_width / _spr_width) * laser_width, laser_height / _spr_height, _g_angle, c_white, 1);
	//draw_line(x_laser_01, y_laser_01, x_laser_02, y_laser_02);
}else{
	draw_sprite(s_player_shadow, 0, x, y);
	depth = -y;

	draw_perspective(x, y + pos_y, 1, 1, angle, 0, 0, function(){
	
		var _body_y = -7;
		
		// --- PLAYER
		var _spr_tail = s_player_tail

		draw_sprite_ext(_spr_tail, tail_index, 0, _body_y, 1, 1, tail_angle, c_white, 1);
	
		var _paw_dist = 6;
		var _paw_marginy = 0;

		var _p_01_x = -_paw_dist;
		var _p_01_y = _paw_marginy + paw_01_y;
		
		var _p_02_x = _paw_dist;
		var _p_02_y = _paw_marginy + paw_02_y;

		var _spr_paw = s_player_paw_air;
		
		draw_sprite_ext(_spr_paw, 0, _p_01_x, _p_01_y, 1, 1, 0, c_white, 1);
		draw_sprite_ext(_spr_paw, 0, _p_02_x, _p_02_y, 1, 1, 0, c_white, 1);
	
		var _spr_hand = s_player_hand;
		var _h_x = -16;
		var _h_y = _body_y + 1 + hand_y;

		draw_sprite_ext(_spr_hand, 0, _h_x, _h_y, 1, 1, 0, c_white, 1);
		
		var _h_x = 16;

		draw_sprite_ext(_spr_hand, 0, _h_x, _h_y, 1, 1, 0, c_white, 1);

		var _spr_body = s_player_body;

		draw_sprite_ext(_spr_body, 0, 0, _body_y, 1, 1, 0, c_white, 1);
		
		var _spr_head = s_player_head;
		var _h_x = 0;
		var _h_y = -10 + _body_y;
		
		draw_sprite_ext(_spr_head, 0, _h_x, _h_y, 1, 1, 0, c_white, 1);

		var _spr_helmet = s_player_head_helmet;

		draw_sprite_ext(_spr_helmet, 0, _h_x, _h_y, 1, 1, 0, c_white, 1);

	});
}