
gpu_set_blendmode(bm_add);

draw_sprite_ext(s_small_light, 0, x, y, 1, 1, 0, color, 1);

gpu_set_blendmode(bm_normal);

draw_self();
