
PAUSE


if(cash != noone){
	sprite = cash.sprite;	
	cash_amount = cash.amount;	
}

if(global.cash[cash_type.wool].amount > 0){
		
	cash = global.cash[cash_type.wool];
	value = 5;
}else if(global.cash[cash_type.cacumber].amount > 0){
		
	cash = global.cash[cash_type.cacumber];
	value = 4;
}else if(global.cash[cash_type.cookie].amount > 0){
		
	cash = global.cash[cash_type.cookie];
	value = 3;
}else cash = noone;

if(image_alpha >= 1 && point_distance(x, y, o_player.x, o_player.y) < 64){
	
	interact_time = 8;
}else{
	delay = 0;
	amount = 0;
	max_delay = 20;
	pitch = 0;
}

if(interact_time-- > 7){
	
	scale = lerp(scale, 1, .15);
	angle.y = lerp(angle.y, -angle.x * .7, .15);
	angle.x += angle.y;
	
	if((pressed && keyboard_check_pressed(ord("E"))) || (!pressed && keyboard_check(ord("E")))){
	
		clicked();
	}else delay = 0;
}else if(interact_time > 0){
	
	scale = lerp(scale, 0, .15);
}else{
	
	angle.x = 90;
}