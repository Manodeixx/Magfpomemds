
xscale = lerp(xscale, go_scale, .1);
yscale = lerp(yscale, 1, .1);
alpha = lerp(alpha, 1, .1);

draw_sprite_ext(sprite_index, image_index, x + shake, y, xscale, yscale, angle, c_white, alpha);

if(flash > 0){
	
	gpu_set_blendmode(bm_add);

	draw_sprite_ext(sprite_index, image_index, x + shake, y, xscale, yscale, angle, c_white, flash);
	draw_sprite_ext(sprite_index, image_index, x + shake, y, xscale, yscale, angle, c_white, flash);
	draw_sprite_ext(sprite_index, image_index, x + shake, y, xscale, yscale, angle, c_white, flash);
	draw_sprite_ext(sprite_index, image_index, x + shake, y, xscale, yscale, angle, c_white, flash);

	gpu_set_blendmode(bm_normal);
}

if(healthbar) draw_health(, y + sprite_height / 2 + 8, sprite_width, life, max_life, alpha);
