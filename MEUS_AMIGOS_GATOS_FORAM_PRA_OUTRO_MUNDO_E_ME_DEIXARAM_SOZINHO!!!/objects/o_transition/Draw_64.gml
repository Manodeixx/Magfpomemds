
draw_self();

if(pass){
	
	alpha = lerp(alpha, go_alpha, go_alpha ? .1 : .15);
	
	//add_y = 0;
	// 30
	// 15
	// 10
	// y = 10 / 15
	draw_set_halign(fa_center);
	draw_set_valign(fa_center);
	draw_set_alpha(alpha);
	draw_set_colour(c_white);
	
	draw_perspective(BW / 2, BH / 2 - (32 * (1 - alpha)) * go_alpha, 1, 1, 0, 0, 0, function(){
		
		draw_sprite_ext(spr_current_planet, 0, current_planet_x, 0, 1, 1, 0, c_white, alpha);
		draw_sprite_ext(spr_center, 0, 0, 0, 1, 1, 0, c_white, alpha);
		draw_sprite_ext(spr_final_planet, 0, final_planet_x, 0, 1, 1, 0, c_white, alpha);
		
		draw_sprite_ext(s_transition_player, 0, player_x, player_y + add_y, 1, 1, 0, c_white, alpha);
		
		draw_text_transformed(0, 24, global.stage >= 4 ? "Um novo Mundo!" : $"Estágio: {global.stage}", 1, 1, 0);
		
	})
	
	draw_set_colour(c_black);
	draw_set_alpha(1);
	draw_set_halign(-1);
	draw_set_valign(-1);
	
	if(timer-- < 0){
		
		var _dist = point_distance(player_x, 0, end_x, 0);
	
		if(player_x != clamp(player_x, end_x - 1, end_x + 1)){
		
			player_x += initial_dist_x / frames * sign(end_x - player_x);
		}else player_x = end_x;
	
		if(player_y != clamp(player_y, end_y - 1, end_y + 1)){
		
			player_y += initial_dist_y / frames * sign(end_y - player_y);
		}else player_y = end_y;
		
		var _t = clamp(_dist / initial_dist_x, 0, 1);
		add_y = -32 * power(4 * _t * (1 - _t), 1.8);
		
		if(timer < -(frames + 20)){
			
			go_alpha = 0;
			if(timer < -(frames + 30)) pass_room = true;
		}
	}
}