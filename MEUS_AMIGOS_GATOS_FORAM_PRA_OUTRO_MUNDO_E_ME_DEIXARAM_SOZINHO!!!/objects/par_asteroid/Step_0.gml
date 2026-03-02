
PAUSE

// --- MOVEMENT
x += hsp;
y += vsp;

// --- LIFE
if(life <= 0){
	
	instance_destroy();
}else{
	
	if(ceil(life) == pos_int_life){
	
		instance_create_layer(x, y, "CASH", coin);
	
		pos_int_life--;
	}
}

// --- DRAW
angle += angle_spd;
image_angle = angle;

// --- RESPAWINING
if(x != clamp(x, -max_margin, BW + max_margin) || y != clamp(y, -max_margin, BH + max_margin)){
	
	respawn();
	init();	
}