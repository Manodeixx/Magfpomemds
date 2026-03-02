function create_transition(_room, _stage = false, _level = false){
	var _t = instance_create_depth(0, 0, -6000, o_transition);
	with(_t){
		
		go_room = _room;
		show_stage = _stage;
		level = _level;
	}
}