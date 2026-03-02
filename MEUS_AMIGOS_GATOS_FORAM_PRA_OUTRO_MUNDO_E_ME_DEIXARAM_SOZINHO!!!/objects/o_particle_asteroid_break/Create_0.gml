
// --- MOVEMENT
spd = random_range(2.0, 3.0);
dir = random(360);

// --- DRAW
image_xscale = random_range(.3, .5);
image_yscale = image_xscale;

scale = random_range(.05, .06);
fric_scale = -random_range(.008, .009);

image_angle = random(360);
angle_spd = random_range(-.83, .83);
damping = random_range(.02, .03);