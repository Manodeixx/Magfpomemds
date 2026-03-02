
if(tutorial == tutorial_3){
	global.space_tutorial = true;
	global.tutorial = true;
	instance_destroy();
	exit;
}else if(global.space_tutorial){
	
	if(!global.in_space_tutorial){
	
		tutorial = tutorial_2;
		init();
		wait = 60;
	}else{
		
		o_landed_ship.go_alpha = .5;
		o_landed_ship.image_alpha = .5;
		
		o_floor_book_01.go_alpha = .5;
		o_floor_book_02.go_alpha = .5;
		o_floor_book_03.go_alpha = .5;
		o_floor_book_04.go_alpha = .5;
		o_enchantment.go_alpha = .5;
		
		o_floor_book_01.image_alpha = .5;
		o_floor_book_02.image_alpha = .5;
		o_floor_book_03.image_alpha = .5;
		o_floor_book_04.image_alpha = .5;
		o_enchantment.image_alpha = .5;
		tutorial = tutorial_3;
		init();
		wait = 60;
	}
}