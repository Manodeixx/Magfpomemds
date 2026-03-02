
len = 20;
dir = random(359);

enchant_x = 312;
paper_x = 270;
paper_angle = -5;
grad_width = 0;

open = false;

timing = 6;

var _b = instance_create_depth(0, 0, depth - 1, o_button_return);
with(_b){
	
	clicked = function(){
		
		effect();
		
		global.pause = false;
		o_enchant_controller.open = false;
	}
}

instance_create_depth(0, 0, depth - 1, o_node_gun_control);
instance_create_depth(0, 0, depth - 1, o_node_gun_size);
instance_create_depth(0, 0, depth - 1, o_node_gun_damage);

instance_create_depth(0, 0, depth - 1, o_node_costume_control);
instance_create_depth(0, 0, depth - 1, o_node_costume_speed);
instance_create_depth(0, 0, depth - 1, o_node_costume_oxygen);

instance_create_depth(0, 0, depth - 1, o_node_ship_refill);
instance_create_depth(0, 0, depth - 1, o_node_ship_size);
instance_create_depth(0, 0, depth - 1, o_node_ship_damage);