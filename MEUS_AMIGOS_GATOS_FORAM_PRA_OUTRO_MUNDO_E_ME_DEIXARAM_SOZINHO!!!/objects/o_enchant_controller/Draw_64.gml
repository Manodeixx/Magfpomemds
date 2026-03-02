
if(open){
	
	if(timing-- < 0 && (keyboard_check_pressed(ord("E")) || keyboard_check_pressed(vk_escape))){
		
		global.pause = false;
		open = false;
	}
	
	grad_width = lerp(grad_width, 1, .04);
	enchant_x = lerp(enchant_x, 0, .05);
	paper_x = lerp(paper_x, 0, .04);
	paper_angle = lerp(paper_angle, 0, .05);
}else{
	timing = 6;
	grad_width = lerp(grad_width, 0, .08);
	enchant_x = lerp(enchant_x, 312, .05);
	paper_x = lerp(paper_x, 270, .06);
	paper_angle = lerp(paper_angle, -5, .025);
}

dir -= .6;

draw_sprite_ext(s_gradient_h, 0, BW + 64 * (1 - grad_width), BH / 2, (BW / sprite_get_width(s_gradient_h)) * grad_width, (BH / sprite_get_height(s_gradient_h)), 0, c_white, 1);

draw_perspective(BW - 16 + enchant_x, BH / 2, 1, 1, 0, 0, 0, function(){
	
	var _table = s_enchanting_table_ui;
	var _table_width = sprite_get_width(_table);
	draw_sprite(_table, 0, 0, 0);
	
	var _margin = 14;
	var _core = s_big_core;
	var _core_width = sprite_get_width(_core);
	
	var _x = -_table_width + _core_width / 2 + _margin;
	var _y = 0;
	
	draw_sprite(s_big_core, 0, _x, _y);
	
	var _spr_wid = sprite_get_width(s_circle_gradient);
	
	gpu_set_blendmode(bm_add);
	
	draw_sprite_ext(s_circle_gradient, 0, _x, _y, 82 / _spr_wid, 82 / _spr_wid, 0, #2ac0f2, 1);
	draw_sprite_ext(s_circle_gradient, 0, _x, _y, 96 / _spr_wid, 96 / _spr_wid, 0, #2ac0f2, 1);
	draw_sprite_ext(s_circle_gradient, 0, _x, _y, 70 / _spr_wid, 70 / _spr_wid, 0, #2ac0f2, 1);
	
	gpu_set_blendmode(bm_normal);
	
	var _dir = dir;
		
	for(var i = 1 ; i <= 3; i ++){
		
		draw_sprite(s_lapis_coin, 0, _x + lengthdir_x(len, _dir), _y + lengthdir_y(len, _dir));
		
		_dir += 360 / 3;
	}
});

pos_x = BW - 5 + paper_x;
pos_y = BH / 2;
draw_perspective(pos_x, pos_y, 1, 1, paper_angle, 0, 0, function(){
	
	var _p_x = pos_x;
	var _p_y = pos_y;
	
	draw_sprite(s_book_cover, 0, 0, 0);
	
	var _paper = s_paper;
	var _paper_height = sprite_get_height(s_paper);
	
	draw_sprite(_paper, 0, 0, -3);
	draw_sprite_ext(_paper, 0, 0, -3, -1, 1, 0, c_white, 1);
	draw_sprite(s_paper_marker, 0, 0, -_paper_height / 2 - 3);
	
	var _x = -48;
	
	var _spacement_x = 57;
	var _spacement_y = 52;
	var _margin_y = 43;
	
	var _y = _paper_height / 2 - 50;
	draw_sprite(s_book_icons1, 0, _x, _y);
	_y -= _margin_y + 8;
	draw_set_halign(fa_center);
	draw_set_valign(fa_center);
	with(o_node_ship_refill){
		
		x = _p_x + _x;
		y = _p_y + _y;
		
		draw(_x, _y + button_y.x);
	}
	
	_y -= _spacement_y;
	
	with(o_node_ship_size){
		
		x = _p_x + _x;
		y = _p_y + _y;
		
		draw(_x, _y + button_y.x);
	}
	
	_y -= _spacement_y;
	
	with(o_node_ship_damage){
		
		x = _p_x + _x;
		y = _p_y + _y;
		
		draw(_x, _y + button_y.x);
	}
	
	_x -= _spacement_x;
	
	var _y = _paper_height / 2 - 50;
	draw_sprite(s_book_icons2, 0, _x, _y);
	_y -= _margin_y + 5;
	
	with(o_node_costume_oxygen){
		
		x = _p_x + _x;
		y = _p_y + _y;
		
		draw(_x, _y + button_y.x);
	}
	
	_y -= _spacement_y;
	
	with(o_node_costume_control){
		
		x = _p_x + _x;
		y = _p_y + _y;
		
		draw(_x, _y + button_y.x);
	}
	
	_y -= _spacement_y;
	
	with(o_node_costume_speed){
		
		x = _p_x + _x;
		y = _p_y + _y;
		
		draw(_x, _y + button_y.x);
	}
	
	_x -= _spacement_x;
	
	var _y = _paper_height / 2 - 50;
	draw_sprite(s_book_icons3, 0, _x, _y);
	_y -= _margin_y;
	
	with(o_node_gun_control){
		
		x = _p_x + _x;
		y = _p_y + _y;
		
		draw(_x, _y + button_y.x);
	}
	
	_y -= _spacement_y;
	
	with(o_node_gun_size){
		
		x = _p_x + _x;
		y = _p_y + _y;
		
		draw(_x, _y + button_y.x);
	}
	
	_y -= _spacement_y;
	
	with(o_node_gun_damage){
		
		x = _p_x + _x;
		y = _p_y + _y;
		
		draw(_x, _y + button_y.x);
	}
	_x -= 36;
	_y -= 10;
	with(o_button_return){
		
		x = _p_x + _x;
		y = _p_y + _y;
		
		draw_sprite_ext(sprite_index, image_index, _x, _y + button_y.x + (add_y * (1 - alpha)), xscale.x, yscale.x, angle.x, image_blend, alpha);
	}
	
	draw_set_halign(-1);
	draw_set_valign(-1);
});
