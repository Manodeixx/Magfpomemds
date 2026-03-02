
// --- SPAWN
margin = 64;
spacement = 240;

asteroids = [

	[[o_asteroid_cookie_cat_01, 3], [o_asteroid_cookie_cat_02, 3], [o_asteroid_cookie_cat_03, 2]],
	[[o_asteroid_cucumber_01, 3], [o_asteroid_cucumber_02, 3], [o_asteroid_cucumber_03, 2]],
	[[o_asteroid_wool_01, 3], [o_asteroid_wool_02, 3], [o_asteroid_wool_03, 2]],
];
var _a = asteroids[global.stage - 1];
len = array_length(_a);

for(var i = 0; i < len; i++){
	
	var _amt = _a[i][1];
	
	repeat(_amt){
		
		var _dir = random_range(-45, 225);
		var _x = BW / 2 + lengthdir_x(random_range(margin, spacement), _dir);
		var _y = BH / 2 + lengthdir_y(random_range(margin, spacement), _dir);
	
		instance_create_layer(_x, _y, "ASTEROIDS", _a[i][0]);
	}
}