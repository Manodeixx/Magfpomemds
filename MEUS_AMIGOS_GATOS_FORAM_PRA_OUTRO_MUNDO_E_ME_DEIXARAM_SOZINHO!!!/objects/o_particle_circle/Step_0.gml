
PAUSE

scale += fric_scale;

image_xscale += scale;
image_yscale = image_xscale;

if(image_xscale <= 0) instance_destroy();