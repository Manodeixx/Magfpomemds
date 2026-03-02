//"[wave]" + 
// --- CONTROL
scribble_font_bake_outline_and_shadow("fnt_matchup", "fnt_matchup_outline", 1, 1, SCRIBBLE_OUTLINE.EIGHT_DIR, 0, false);
scribble_font_set_default("fnt_matchup_outline");
scribble_anim_wave(2, 25, .1);
window_set_fullscreen(true);
draw_set_font(fnt_matchup);
audio_group_load(gp_musics);
audio_group_load(gp_sounds);
global.pause = false;
global.time = 0;

display_reset(0, 1);

global.stage = 0;

// --- UPGRADES
global.nodes_level = {};

global.player = {
	
	move_speed: 1,
	speed_fric: 1,
	oxygen_tank: 10,
}

global.oxygen_max_time = 0;
global.oxygen_time = 0;

global.gun = {
	
	damage: 1,
	width: 1,
	control: 1,
}

global.ship = {
	
	refill: 0,
	damage: .25,
	width: 0,
}

// --- TUTOMIAU
global.tutorial = false;
global.space_tutorial = false;
global.in_space_tutorial = false;

global.enchant = false;
global.shopped = false;
global.init = false;

win_frase = [
    "Você é o meu GOAT!",
    "Parece que foi dessa vez!",
    "A NoneClass arrasa!",
    "Faz o save manual!",
    "Aí sim, neném!",
    "Que jogo bom, né!?",
    "DOPAMINA, YEAH!",
    "Se fosse DieFrosty..."
]

lose_frase = [
    "BAH!",
    "De novo?",
    "LMAO!",
    "Melhor ir ver OSNI.",
    "Que tal Onikura?",
    "Washed.",
    "Skill issue.",
    "QUE MISTÉRIO.",
    "NT, lil blud."
]

// --- MONEY
enum cash_type {
	
	cash,
	cookie,
	cacumber,
	wool,
}

global.cash = [
	
	{
		sprite: s_lapis_coin,
		amount: 0,
		unlock: false,
	},
	
	{
		sprite: s_cookie_cat_coin,
		amount: 0,
		unlock: false,
	},
	
	{
		sprite: s_cucumber_coin,
		amount: 0,
		unlock: false,
	},
	
	{
		sprite: s_wool_coin,
		amount: 0,
		unlock: false,
	}
]


// --- LEVEL
init_level = function(){
	
	global.save_cash = [];
 
	for(var i = 0; i < array_length(global.cash); i++){
	
		array_push(global.save_cash, {
			
			amount: global.cash[i].amount,
		});
	}
	
	global.stage = 0;
	global.oxygen_max_time = (global.player.oxygen_tank * 60);
	global.oxygen_time = global.oxygen_max_time;
	init_stage();
}

init_stage = function(){
	
	global.oxygen_time += global.oxygen_max_time * global.ship.refill;
	global.oxygen_time = clamp(global.oxygen_time, 0, global.oxygen_max_time);
	
	finish = false;
	surf_panel = noone;
	button = true;
	items = 4;
	add_y = -10;
	fric_alpha = .08;
	wait = 12;
	gradient_alpha = 0;
	subtitle_alpha = 0;
	for(var i = 0; i < items; i++){

		texts[i] = new Vector2d(12 + (wait * i), 0);
	}
	
}

init_level();

// --- FUNCTIONS
money_count = function(){
	
	coins = [];
	
	for(var i = 0; i < array_length(global.cash); i++){
		var _s = global.cash[i];
		if(_s.unlock){
			
			array_push(coins, _s);
		}
	}
	
	len = array_length(coins);
	coins_x = [];
	for(var i = 0; i < len; i++){
		
		coins_x[i] = [16 * i, -128];
	}
}

money_count();

global.frame_coin = 0;

depth = -5000;