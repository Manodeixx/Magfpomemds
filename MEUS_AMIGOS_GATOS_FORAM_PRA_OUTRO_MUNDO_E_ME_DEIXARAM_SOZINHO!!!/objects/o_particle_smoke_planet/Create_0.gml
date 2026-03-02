
// --- MOVEMENT
dir = 90 + random_range(-30, 30);
spd = random_range(2.6, 2.4);

momentum_dir = 0;
momentum_spd = 0;

fric = .98;

// --- DRAW
colour = [c_white, #fffd00, #ff6406, #a2a2a2];
len = array_length(colour);

index = 0;
blend = 0;
blend_spd = random_range(.1, .04);

image_xscale = random_range(.5, 2);
image_yscale = image_xscale;

scale = .01;

image_angle = random(359);
angle = random_range(-.35, .35);
if(y > BH && layer_get_name(layer) == "PARTICLE_UP") depth = -y;