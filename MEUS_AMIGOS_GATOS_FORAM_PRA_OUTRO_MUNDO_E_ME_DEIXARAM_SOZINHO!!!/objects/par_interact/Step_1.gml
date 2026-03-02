
PAUSE

if(image_alpha >= 1 && point_distance(x, y, o_player.x, o_player.y) < 64){
	
	interact_time = 8;
}

if(interact_time-- > 7){
	
	scale = lerp(scale, 1, .15);
	angle.y = lerp(angle.y, -angle.x * .7, .15);
	angle.x += angle.y;
	
	if((pressed && keyboard_check_pressed(ord("E"))) || (!pressed && keyboard_check(ord("E")))){
	
		clicked();
	}
}else if(interact_time > 0){
		
	scale = lerp(scale, 0, .15);
}else{
	
	angle.x = 90;
}