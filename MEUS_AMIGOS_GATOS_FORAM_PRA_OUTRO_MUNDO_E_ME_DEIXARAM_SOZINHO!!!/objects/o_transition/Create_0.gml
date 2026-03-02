
x = -sprite_width / 2;
in = true;
fric = .08;
pos_x = 64;
pass = false;
audio_play_sound(snd_transition, 100, false,,, 1);
stage_alpha = 0;
depth = -9000;
go_room = room;
show_stage = false;

// --- STAGE SYS
spr_center = s_transition_center_area;
spr_center_width = sprite_get_width(spr_center);

spr_current_planet = s_transition_current_planet;
spr_current_planet_width = sprite_get_width(spr_current_planet);

spr_final_planet = s_transition_final_planet;
spr_final_planet_width = sprite_get_width(spr_final_planet);

margin = 4

current_planet_x = -spr_center_width / 2 - spr_current_planet_width / 2 - margin
final_planet_x = spr_center_width / 2 + spr_final_planet_width / 2 + margin

index = global.stage;
positions = [
	[current_planet_x, -26],
	[-49, -13],
	[0,  -13],
	[49,  -13],
	[final_planet_x, -26],
]
go_alpha = 1;
pass_room = false;
frames = 30;
timer = 60;
add_y = 0
player_x = positions[index][0];
player_y = positions[index][1];
	
end_x = positions[index + 1][0];
end_y = positions[index + 1][1];

initial_dist_x = point_distance(player_x, 0, end_x, 0);
initial_dist_y = point_distance(player_y, 0, end_y, 0);
alpha = 0;