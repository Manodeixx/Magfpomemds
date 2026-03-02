
pos_x = dsin((global.time + diff) / 10) * 5;

draw_sprite_pos(sprite_index, image_index,
	bbox_left + pos_x,
	bbox_top,
	bbox_right+ pos_x,
	bbox_top,
	bbox_right,
	bbox_bottom,
	bbox_left,
	bbox_bottom,
	1
	);