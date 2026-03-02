
image_angle += angle_spd;

hsp *= fric;
vsp *= fric;
pos_vsp += grav;

if(deathtime-- < 0){
	
	image_xscale -= scale;
	image_yscale = image_xscale;
	
	if(image_xscale < 0) instance_destroy();
}


x += hsp;
y += vsp + pos_vsp;