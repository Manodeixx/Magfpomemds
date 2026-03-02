var _cursor = instance_position(device_mouse_x_to_gui(0), device_mouse_y_to_gui(0), id);

if(wait-- < 0){
	
	button_y.y = lerp(button_y.y, (going_y - button_y.x) * .4, .25);
	button_y.x += button_y.y;

	xscale.y = lerp(xscale.y, (image_xscale - xscale.x) * .5, .25);
	xscale.x += xscale.y;

	yscale.y = lerp(yscale.y, (image_yscale - yscale.x) * .7, .25);
	yscale.x += yscale.y;

	angle.y = lerp(angle.y, -angle.x * .7, .25);
	angle.x += angle.y;

	alpha = lerp(alpha, 1, fric_alpha);
	
	if(_cursor){
	
		if(going_y != hover_y){
		
			hover();
			going_y = hover_y;
		}
	
		if(global.mouse_left_pressed){
		
			clicked();
		}
	}else{
	
		going_y = base_y;
	
		image_blend = color;
	}
}
