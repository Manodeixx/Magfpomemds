
dir = lerp(dir, pos_dir, .1);

x += lengthdir_x(spd, dir);
y += lengthdir_y(spd, dir);

if(random(100) < 1){
	
	pos_dir = random(359);
	spd = random_range(.16, .3);
}

if(deathtime-- < 0){
	
	image_xscale = lerp(image_xscale, 0, .1);
	image_yscale = image_xscale;
	
	if(image_xscale <= 0) instance_destroy();
}else{
	
	image_xscale = lerp(image_xscale, go_scale, .1);
	image_yscale = image_xscale;
}

depth = -5000;