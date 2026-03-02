
image_index = choose(0, 1);

dir = 90 + random_range(-70, 70);
spd = random_range(.3, .36);
momentum_spd = 0;
momentum_dir = 0;

fric = .98;
image_xscale = random_range(.3, 1);
image_yscale = image_xscale;

image_angle = random(359);
angle_spd = random_range(0.91, 0.91);