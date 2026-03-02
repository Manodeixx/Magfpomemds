
// --- MOVEMENT
spd = random_range(-0.53, -0.57);

// --- DRAW
image_xscale = random_range(.2, 1);
image_yscale = image_xscale;

image_alpha = 20 / 255;
image_speed = 0;

image_index = irandom(image_number - 1);

// --- FUNCTION
respawn = function(){
	
	x = BW + random_range(64, 128);
	y = random_range(16, BW - 16);
	spd = random_range(-0.53, -0.57);
	
	image_xscale = random_range(.2, 1);
	image_yscale = image_xscale;
	
	image_index = irandom(image_number - 1);
}