function sleep(_mili){
	
	var _time = current_time + _mili;
	while(current_time < _time){};
	return true;
}