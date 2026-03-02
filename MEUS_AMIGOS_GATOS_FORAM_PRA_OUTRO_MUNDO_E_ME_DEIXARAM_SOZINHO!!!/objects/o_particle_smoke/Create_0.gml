
// --- MOVEMENT
dir = random(359);
spd = .2;

fric = .99;
momentum_dir = 0;
momentum_spd = 0;

// --- DRAW
colour = [c_white, #fffd00, #ff6406, #a2a2a2];
len = array_length(colour);

index = 0;
blend = 0;
blend_spd = random_range(.5, .4);

image_xscale = random_range(.5, 1);
image_yscale = image_xscale;

scale = .02;
fric_scale = -random_range(.002, .004);

image_angle = random(359);
angle = random_range(-.1, .1);