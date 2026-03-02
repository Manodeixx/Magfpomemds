
PAUSE

len *= fric;

image_xscale = lerp(image_xscale, 0, .06);
image_yscale = image_xscale;

image_angle = dir;

if(len <= .1) instance_destroy();
