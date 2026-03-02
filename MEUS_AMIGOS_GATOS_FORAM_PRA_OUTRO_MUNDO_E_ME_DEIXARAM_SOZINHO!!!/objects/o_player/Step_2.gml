
PAUSE

// --- MOVEMENT
if(state == player_states.air){
	
	x += hsp + hsp_knock;
	y += vsp + vsp_knock;
}else{

	move_and_collide(hsp, vsp, o_wall);
}

var _margin = 16;

x = clamp(x, _margin, BW - _margin);
y = clamp(y, _margin, BH - _margin);

var _spr_tail = s_player_tail
tail_index += sprite_get_speed(_spr_tail) / 60;
