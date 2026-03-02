
draw_sprite(s_loopcap_pixel_logo_smaller, 0, BW - string_width(text) / 2 - 16, pos_y - 32);

pos_y += spd;
draw_set_halign(fa_center);
draw_set_valign(fa_top);
draw_text_ext_shadow(BW - string_width(text) / 2 - 16, pos_y, text, 14, 240, 1, 1, 0);
draw_set_halign(-1);
draw_set_valign(-1);

if(step && pos_y <= (-BH / 2) - 128){
	step = false;
	global.stage = 0;
	create_transition(r_menu);
}