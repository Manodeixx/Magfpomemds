
// --- MOVEMENT
dir = random(359);
len = random_range(24, 20);
fric = random_range(1.005, 1);
fric_speed = -random_range(.0015, .001);

// --- DRAW
go_scale = random_range(.2, .8);
image_xscale = 0;
image_yscale = image_xscale;

image_angle = dir;
//angle = random_range(-4, 4);
