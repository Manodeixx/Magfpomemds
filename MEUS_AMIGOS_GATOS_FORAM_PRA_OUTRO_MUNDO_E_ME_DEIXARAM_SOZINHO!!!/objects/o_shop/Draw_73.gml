
if(interact_time-- > 0){
	
	draw_perspective(x + int_x, y + int_y, scale, scale, angle.x, 0, 0, function(){
		
		var _arrow = s_dialog_box_arrow;
		var _arrow_hei =  sprite_get_height(_arrow);
		
		var _dial = s_dialog_box;
		var _dial_wid =  sprite_get_width(_dial);
		var _dial_hei =  sprite_get_height(_dial);
		var _wid = 86;
		var _hei = 34;
		var _xsc = _wid / _dial_wid;
		var _ysc = _hei / _dial_hei;
		
		var _y = -_arrow_hei + 2;
		
		draw_sprite_ext(_dial, 0, 0, _y, _xsc, _ysc, 0, c_white, 1);
		
		var _bg = s_background_dialog;
		
		draw_sprite_ext(_bg, 0, -_wid / 2 + 3, _y - 4, ((_wid - 6) / sprite_get_width(_bg)) * (delay / max_delay), (_hei - 8) / sprite_get_height(_bg), 0, c_white, 1);
		
		draw_sprite(_arrow, 0, 0, -_arrow_hei);
		
		var _mid_y = _y - _hei / 2;
		
		draw_sprite(s_arrow_right, 0, 0, _mid_y);
		
		draw_set_halign(fa_top);
		draw_set_valign(fa_center);
		
		var _x = -25;
		
		draw_sprite(sprite, 0, _x, _mid_y);
		
		draw_text_shadow(_x + 2, _mid_y + 5, cash_amount, 1, 1, 0);
		
		var _x = 25;
		
		draw_sprite(s_lapis_coin, 0, _x, _mid_y);
		
		draw_text_shadow(_x + 2, _mid_y + 5, amount, 1, 1, 0);
		
		draw_set_halign(-1);
		draw_set_valign(-1);
	});
}