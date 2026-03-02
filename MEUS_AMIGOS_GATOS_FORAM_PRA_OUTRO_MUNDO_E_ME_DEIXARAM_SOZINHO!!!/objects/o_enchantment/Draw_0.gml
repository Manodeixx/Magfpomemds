image_alpha = lerp(image_alpha, go_alpha, .1);
draw_sprite_ext(sprite_index, image_index, x, y, 1, 1, 0, c_white, image_alpha);

var _x = x + orb_x;
var _y = y + orb_y;

gpu_set_blendmode(bm_add);

draw_sprite_ext(s_small_light, 0, _x, _y, 1, 1, 0, #2ac0f2, image_alpha);
draw_sprite_ext(s_small_light, 0, _x, _y, 1, 1, 0, #2ac0f2, image_alpha);

draw_sprite_ext(s_background_gradient, 0, _x, _y, .18, .18, 0, #2ac0f2, image_alpha);

gpu_set_blendmode(bm_normal);

draw_sprite_ext(s_enchantment_table_orb, 0, _x, _y, 1, 1, 0, c_white, image_alpha);

PAUSE

if(particle_orb-- < 0){
	
	var _o = instance_create_depth(_x, _y, depth - 1, o_particle_orb);
	_o.image_alpha = image_alpha;
	particle_orb = 7;
}

if(particle_circle-- < 0){
	
	var _o = instance_create_depth(_x, _y, depth - 2, o_particle_circle_orb);
	_o.image_alpha = image_alpha;
	particle_circle = 4;
}