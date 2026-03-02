
if(hover_time > 0){
	
	draw_set_halign(fa_center);
	draw_set_valign(fa_center);
	
	draw_set_alpha(book_alpha);
	
	draw_perspective(96, 70 + book_y.x, 1, 1, book_angle.x, 0, 0, function(){
		
		var _tool = s_tooltip;
		var _tool_height = sprite_get_height(_tool);
		var _tool_width = sprite_get_width(_tool);
		
		draw_sprite_ext(_tool, 0, 0, 0, 1, 1, 0, c_white, book_alpha);
		
		var _margin = 18;
		
		draw_text_shadow(0, -_tool_height / 2 + _margin, "[wave]" + title, 1, 1, 0);
		
		var _margin = 48;
		
		draw_text_ext_shadow(0, -_tool_height / 2 + _margin, desc, 12, _tool_width - 16, 1, 1, 0);
		
		var _margin = -48;
		
		var _v_01 = percent ? round(struct[$ struct_var] * 100) : struct[$ struct_var];
		var _v_02 = percent ? round(pos_value * 100) : pos_value;
		
		if(sprite_index != s_upgrade_frames_03) draw_text_shadow(0, _tool_height / 2 + _margin, $"{_v_01}{percent ? "%" : ""} -> {_v_02}{percent ? "%" : ""}", 1, 1, 0);
		
		var _margin = -33;
		
		draw_text_shadow(0, _tool_height / 2 + _margin, sprite_index == s_upgrade_frames_03 ? "MAX!" : $"{price} [s_small_lazuli, 0]", 1, 1, 0);
	});
	
	draw_set_alpha(1);
	
	draw_set_halign(-1);
	draw_set_valign(-1);
}