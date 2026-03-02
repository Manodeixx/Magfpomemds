
PAUSE
spd *= fric;
momentum_spd *= fric;

image_angle += angle_spd;

x += lengthdir_x(spd, dir) + lengthdir_x(momentum_spd, momentum_dir);
y += lengthdir_y(spd, dir) + lengthdir_y(momentum_spd, momentum_dir);