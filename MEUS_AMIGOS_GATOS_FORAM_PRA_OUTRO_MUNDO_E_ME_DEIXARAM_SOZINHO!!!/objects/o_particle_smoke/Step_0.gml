
PAUSE

spd *= fric;
// --- MOVEMENT
x += lengthdir_x(spd, dir) + lengthdir_x(momentum_spd, momentum_dir);
y += lengthdir_y(spd, dir) + lengthdir_y(momentum_spd, momentum_dir);

// --- DRAW
// -- COLOR
var _index = index;
var _pos_index = min(len - 1, index + 1);

image_blend = merge_colour(colour[index], colour[_pos_index], blend);
image_index = _index;
blend += blend_spd;
depth += 1;

if(blend >= 1){
	
	blend = 0;
	index++;
}

// -- SCALE
if(index >= len - 1){
	
	image_xscale -= .1;
	image_xscale = clamp(image_xscale, 0, 2);
}else{
	
	image_xscale += scale;
	image_xscale = clamp(image_xscale, .2, 2);
}


image_yscale = image_xscale;
scale += fric_scale;

image_angle += angle;

// --- DESTROY
if(index >= len || image_xscale <= 0){
	
	instance_destroy();
}