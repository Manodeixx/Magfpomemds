
PAUSE

x += lengthdir_x(spd * fric, dir);
y += lengthdir_y(spd * fric, dir);

if(deathtime-- < 0){
	
	image_xscale -= .02;
	image_yscale = image_xscale;
	
	if(image_xscale <= 0){
		
		instance_destroy();
	}
}