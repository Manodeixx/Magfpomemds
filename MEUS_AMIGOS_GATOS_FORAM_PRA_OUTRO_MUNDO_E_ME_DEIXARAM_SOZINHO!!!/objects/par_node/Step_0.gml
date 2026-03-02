var _cursor = instance_position(device_mouse_x_to_gui(0), device_mouse_y_to_gui(0), id);

price = level_price[min(level, array_length(level_price) - 1)];

button_y.y = lerp(button_y.y, (going_y - button_y.x) * .4, .25);
button_y.x += button_y.y;

xscale.y = lerp(xscale.y, (image_xscale - xscale.x) * .5, .25);
xscale.x += xscale.y;

yscale.y = lerp(yscale.y, (image_yscale - yscale.x) * .7, .25);
yscale.x += yscale.y;

angle.y = lerp(angle.y, -angle.x * .7, .25);
angle.x += angle.y;

book_y.y = lerp(book_y.y, (0 - book_y.x) * .4, .25);
book_y.x += book_y.y;

book_angle.y = lerp(book_angle.y, -book_angle.x * .7, .25);
book_angle.x += book_angle.y;

hover_time--;
book_alpha = lerp(book_alpha, hover_time >= 7, .25);

if(_cursor){
	
	if(going_y != hover_y){
		
		hover();
		going_y = hover_y;
	}
	
	hover_time = 8;
	
	if(image_blend == c_white && level < level_max){
		
		if(global.mouse_left_pressed){
		
			clicked();
		}
	}
}else{
	
	going_y = base_y;
}

if(sprite_index != s_upgrade_frames_03){
	
	if(is_array(value)){
		
		pos_value = value[level];
	}else{
		
		pos_value = struct[$ struct_var] + value;
	}

	if(global.cash[cash_type.cash].amount >= price){
	
		image_blend = c_white;
	}else{
	
		image_blend = c_gray;
	}
}else image_blend = c_white;

if(level > 0){
	
	if(level < level_max){
		
		sprite_index = s_upgrade_frames_02;
	}else{
		
		sprite_index = s_upgrade_frames_03;
	}
}else sprite_index = s_upgrade_frames_01;
