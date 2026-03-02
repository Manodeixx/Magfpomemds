
// --- MOVEMENT
spd = random_range(2.5, 3.5);
dir = random(360);
image_angle = dir;

// --- DRAW
image_xscale = random_range(.3, .7);
image_yscale = image_xscale;

scale = random_range(.05, .06);
fric_scale = -random_range(.008, .009);
angle_spd = 0;
damping = .04;