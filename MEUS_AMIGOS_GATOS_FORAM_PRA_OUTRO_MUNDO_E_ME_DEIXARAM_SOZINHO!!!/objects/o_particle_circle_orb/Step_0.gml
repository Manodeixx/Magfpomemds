
PAUSE

fric += fric_speed;
len *= min(1, fric);

image_xscale = lerp(image_xscale, go_scale, .15);
image_yscale = image_xscale;

image_angle = dir;

if(len <= .1) instance_destroy();
