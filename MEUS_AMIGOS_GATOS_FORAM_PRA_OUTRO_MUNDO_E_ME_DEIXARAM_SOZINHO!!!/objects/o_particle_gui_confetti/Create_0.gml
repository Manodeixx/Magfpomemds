
image_index = irandom(4);
spd_all = 2;
dir = random_range(90, 0);
spd = random_range(1.2, 12) * spd_all;

hsp = lengthdir_x(spd, dir);
vsp = lengthdir_y(spd, dir);
pos_vsp = 0;
grav = .025 * spd_all;

fric = .955;
deathtime = random_range(40, 80);
scale = .1 * spd_all;

image_angle = random(359);
angle_spd = random_range(-5.58, 5.58);

image_xscale = random_range(.3, 1.5);
image_yscale = image_xscale;
