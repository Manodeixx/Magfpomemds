
PAUSE

x += lengthdir_x(spd, dir);
y += lengthdir_y(spd, dir);

if(deathtime-- < 0){
	
	image_xscale -= 0.06;
	image_yscale = image_xscale;
	
	if(image_xscale <= 0) instance_destroy();
}