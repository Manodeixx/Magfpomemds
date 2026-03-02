tutorial_text = "Tutomiaw";
title_scale = 1;
title_color = c_white;
if(!global.space_tutorial && !global.tutorial){
	
	o_shop.image_alpha = .5;
	o_miau_sign.image_alpha = .5;
	o_floor_book_01.image_alpha = .5;
	o_floor_book_02.image_alpha = .5;
	o_floor_book_03.image_alpha = .5;
	o_floor_book_04.image_alpha = .5;
	o_enchantment.image_alpha = .5;
	
	
	o_shop.go_alpha = .5;
	o_miau_sign.go_alpha = .5;
	o_floor_book_01.go_alpha = .5;
	o_floor_book_02.go_alpha = .5;
	o_floor_book_03.go_alpha = .5;
	o_floor_book_04.go_alpha = .5;
	o_enchantment.go_alpha = .5;
	//instance_destroy(inst_C31B153)
	//instance_destroy(inst_578D5926)
	
	o_player.x = BW / 2
	o_player.y = BH / 2
}else{
	
	instance_destroy();
	exit;
}

tutorial_1 = [

	["Seu mundo esta destruido. Encontre a nave reserva.", function(){
		var _t = global.init;
		
		return _t
	}],
];

tutorial_2 = [

	["Quebre todos os asteroides para continuar sua viagem.", function(){
		var _a = global.cash[cash_type.cookie].amount > 0;
		
		return _a
	}]
];

tutorial_2_2 = [

	["Fique atento com seu tanque de oxigenio!", function(){
		var _a = global.oxygen_time <= 0;
		
		return _a
	}]
];

tutorial_3 = [

	["Venda seus itens no Shop.", function(){
		var _s = global.shopped;
		if(_s){
			
			o_floor_book_01.go_alpha = 1;
			o_floor_book_02.go_alpha = 1;
			o_floor_book_03.go_alpha = 1;
			o_floor_book_04.go_alpha = 1;
			o_enchantment.go_alpha = 1;
		}
		 
		return _s
	}],
	
	["Acesse a mesa de melhorias.", function(){
		var _e = global.enchant;
		if(_e){
			
			if(o_landed_ship.go_alpha != 1){
					
				o_landed_ship.go_alpha = 1;	
				title_scale = 1.2;
				title_color = c_lime;
				tutorial_text = "Tutomiaw concluído!";
			}
		}
		return _e
	}],
];

tutorial = tutorial_1;

init = function(){
	
	wait_out = 0;
	alpha = 0;
	go_in = true;
	confirm = []
	for(var i = 0; i < array_length(tutorial); i++){
		text[i] = 1;
		confirm[i] = false;
	}
}

init();

depth = -9000;
wait = 60;