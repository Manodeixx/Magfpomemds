
PAUSE

x += lengthdir_x(spd, dir);
y += lengthdir_y(spd, dir);

spd = spd * (1 - damping);

image_xscale += scale;

image_yscale = image_xscale;
scale += fric_scale;

image_angle += angle_spd;

if(image_xscale <= 0) instance_destroy();