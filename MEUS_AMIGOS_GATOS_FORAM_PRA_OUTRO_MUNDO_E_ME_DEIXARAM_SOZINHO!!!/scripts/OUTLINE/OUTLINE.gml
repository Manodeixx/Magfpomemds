
function draw_text_shadow(_x, _y, _str, _xsc, _ysc, _ang, _shadowx = 1, _shadowy = 1, _color = c_white, _amount = 1){
	/*
	draw_set_colour(c_black);
	draw_set_alpha(draw_get_alpha());
	
	draw_text_transformed(_x + _shadowx - _xsc, _y + _shadowy, _str, _xsc, _ysc, _ang);
	draw_text_transformed(_x + _shadowx + _xsc, _y + _shadowy, _str, _xsc, _ysc, _ang);
	draw_text_transformed(_x + _shadowx, _y + _shadowy - _ysc, _str, _xsc, _ysc, _ang);
	draw_text_transformed(_x + _shadowx, _y + _shadowy + _ysc, _str, _xsc, _ysc, _ang);
	
	draw_text_transformed(_x + _shadowx - _xsc, _y + _shadowy - _ysc, _str, _xsc, _ysc, _ang);
	draw_text_transformed(_x + _shadowx + _xsc, _y + _shadowy - _ysc, _str, _xsc, _ysc, _ang);
	
	draw_text_transformed(_x + _shadowx - _xsc, _y + _shadowy + _ysc, _str, _xsc, _ysc, _ang);
	draw_text_transformed(_x + _shadowx + _xsc, _y + _shadowy + _ysc, _str, _xsc, _ysc, _ang);
	
	draw_text_transformed(_x + _shadowx, _y + _shadowy + _ysc * 2, _str, _xsc, _ysc, _ang);
	draw_text_transformed(_x + _shadowx - _xsc, _y + _shadowy + _ysc * 2, _str, _xsc, _ysc, _ang);
	draw_text_transformed(_x + _shadowx + _xsc, _y + _shadowy + _ysc * 2, _str, _xsc, _ysc, _ang);
	
	draw_set_colour(_color);
	
	draw_text_transformed(_x, _y, _str, _xsc, _ysc, _ang);*/
	
	/*str = _str;
	color = _color;
	shadowx = _shadowx;
	shadowy = _shadowy;
	amount = _amount;
	
	draw_perspective(_x, _y, _xsc, _ysc, _ang, 0, 0, function(){
		
		for(var i = amount; i > 0; i--){
		
			//scribble(_str).transform(_xsc, _ysc, _ang).blend(_color, draw_get_alpha()).draw(_x + _shadowx * i, _y);
			//scribble(_str).transform(_xsc, _ysc, _ang).blend(_color, draw_get_alpha()).draw(_x, _y + _shadowy * i);
			scribble(str).align(draw_get_halign(), draw_get_valign()).blend(color, draw_get_alpha()).draw(shadowx * i, shadowy * i);
		}
		
		scribble(str).align(draw_get_halign(), draw_get_valign()).blend(color, draw_get_alpha()).draw(0, 0);
	});*/
	//scribble(_str).align(draw_get_halign(), draw_get_valign()).transform(_xsc, _ysc, _ang).blend(_color, draw_get_alpha()).draw(_x, _y + 2);
	//scribble(_str).align(draw_get_halign(), draw_get_valign()).transform(_xsc, _ysc, _ang).shadow(c_black, draw_get_alpha()).blend(_color, draw_get_alpha()).draw(_x, _y + 1);
	scribble(_str).align(draw_get_halign(), draw_get_valign()).transform(_xsc, _ysc, _ang).shadow(c_black, draw_get_alpha()).blend(_color, draw_get_alpha()).draw(_x, _y);
}


function draw_text_ext_shadow(_x, _y, _str, _sep = 8, _width = BW, _xsc, _ysc, _ang, _shadowx = 0, _shadowy = 0, _color = c_white){
	/*
	draw_set_colour(c_black);
	draw_set_alpha(draw_get_alpha());
	
	draw_text_ext_transformed(_x + _shadowx - _xsc, _y + _shadowy, _str, _sep, _width, _xsc, _ysc, _ang);
	draw_text_ext_transformed(_x + _shadowx + _xsc, _y + _shadowy, _str, _sep, _width, _xsc, _ysc, _ang);
	draw_text_ext_transformed(_x + _shadowx, _y + _shadowy - _ysc, _str, _sep, _width, _xsc, _ysc, _ang);
	draw_text_ext_transformed(_x + _shadowx, _y + _shadowy + _ysc, _str, _sep, _width, _xsc, _ysc, _ang);
	
	draw_text_ext_transformed(_x + _shadowx - _xsc, _y + _shadowy - _ysc, _str, _sep, _width, _xsc, _ysc, _ang);
	draw_text_ext_transformed(_x + _shadowx + _xsc, _y + _shadowy - _ysc, _str, _sep, _width, _xsc, _ysc, _ang);
	
	draw_text_ext_transformed(_x + _shadowx - _xsc, _y + _shadowy + _ysc, _str, _sep, _width, _xsc, _ysc, _ang);
	draw_text_ext_transformed(_x + _shadowx + _xsc, _y + _shadowy + _ysc, _str, _sep, _width, _xsc, _ysc, _ang);
			 
	draw_text_ext_transformed(_x + _shadowx, _y + _shadowy + _ysc * 2, _str, _sep, _width, _xsc, _ysc, _ang);
	draw_text_ext_transformed(_x + _shadowx - _xsc, _y + _shadowy + _ysc * 2, _str, _sep, _width, _xsc, _ysc, _ang);
	draw_text_ext_transformed(_x + _shadowx + _xsc, _y + _shadowy + _ysc * 2, _str, _sep, _width, _xsc, _ysc, _ang);
			
	draw_set_colour(-1);
			
	draw_text_ext_transformed(_x, _y, _str, _sep, _width, _xsc, _ysc, _ang);*/
	
	//scribble(_str).wrap(_width).align(draw_get_halign(), draw_get_valign()).transform(_xsc, _ysc, _ang).blend(_color, draw_get_alpha()).draw(_x, _y + 2);
	//scribble(_str).wrap(_width).align(draw_get_halign(), draw_get_valign()).transform(_xsc, _ysc, _ang).blend(_color, draw_get_alpha()).draw(_x, _y + 1);
	scribble(_str).wrap(_width).line_spacing(_sep).align(draw_get_halign(), draw_get_valign()).transform(_xsc, _ysc, _ang).shadow(c_black, draw_get_alpha()).blend(_color, draw_get_alpha()).draw(_x, _y);
}