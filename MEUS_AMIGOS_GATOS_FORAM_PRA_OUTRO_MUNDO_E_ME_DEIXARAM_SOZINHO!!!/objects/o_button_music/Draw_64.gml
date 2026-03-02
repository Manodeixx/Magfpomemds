
draw_sprite_ext(sprite_index, image_index, x, y + button_y.x + (add_y * (1 - alpha)), xscale.x, yscale.x, angle.x, image_blend, alpha);

draw_set_colour(c_black);

draw_set_halign(fa_center);
draw_set_valign(fa_center);
draw_set_alpha(alpha);

draw_text_shadow(x, y + button_y.x + (add_y * (1 - alpha)) - 2, str, xscale.x / image_xscale, yscale.x / image_yscale, angle.x);

draw_set_alpha(1);
draw_set_halign(-1);
draw_set_valign(-1);

if(button_x){
	
	draw_sprite_ext(s_button_x, image_index, x, y + button_y.x + (add_y * (1 - alpha)), xscale.x, yscale.x, angle.x, image_blend, alpha);
}