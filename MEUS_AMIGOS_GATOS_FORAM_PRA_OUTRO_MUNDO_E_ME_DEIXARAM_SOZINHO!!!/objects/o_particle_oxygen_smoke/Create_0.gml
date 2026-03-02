
// --- MOVEMENT
dir = random_range(10, 110);
spd = random_range(0.58, .98);

fric = .99;
momentum_dir = 0;
momentum_spd = 0;

// --- DRAW
colour = [c_white, #939393, #3b3b3b, #3b3b3b];
len = array_length(colour);

index = 0;
blend = 0;
blend_spd = random_range(.07, .05);

image_xscale = random_range(.3, 1);
image_yscale = image_xscale;

scale = .014;

image_angle = random(359);
angle = random_range(-.1, .1);