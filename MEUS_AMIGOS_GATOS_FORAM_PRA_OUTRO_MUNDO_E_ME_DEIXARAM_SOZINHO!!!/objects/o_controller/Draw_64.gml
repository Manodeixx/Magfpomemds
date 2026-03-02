 
if(room != r_space && room != r_planet) exit;

var _margin = 24;
var _spacement = 32;

draw_set_halign(fa_left);
draw_set_valign(fa_middle);

for(var i = 0; i < len; i++){
	if(coins_x[i][0]-- < 0)coins_x[i][1] = lerp(coins_x[i][1], 0, .15);
	var _x = coins_x[i][1];
	var _y = BH - _margin - _spacement * i;
	
	draw_sprite_ext(s_cash_panel, 0, _x, _y, 6, 1, 0, c_white, .7);
	
	_x += 16;
	
	draw_sprite(coins[i].sprite, 0, _x, _y);
	
	draw_text_shadow(_x + 16, _y - 1, "= " + string(coins[i].amount), 1, 1, 0);
}

if(finish){
	
	if(o_player.dead){
		gradient_alpha = lerp(gradient_alpha, 1, fric_alpha);
		if(!surface_exists(surf_panel)) surf_panel = surface_create(BW, BH);

		var _spr = s_panel;
		var _spr_wid = sprite_get_width(_spr);
	
		var _wid = 184;
		var _hei = 220;
	
		if(button){
		
			global.pause = true;
		
			panel_coins = [];
		
			for(var i = 0; i < array_length(global.cash); i++){
			
				if(global.cash[i].amount > global.save_cash[i].amount){
				
					array_push(panel_coins, {
					
						sprite: global.cash[i].sprite,
						amount: global.cash[i].amount - global.save_cash[i].amount,
					});
				}
			}
		
			var _x = 42;
			var _y = -32;
			
			if(!global.tutorial){
				
				with(instance_create_depth(BW / 2, BH / 2 + _hei / 2 + _y, -6000, o_button)){
			
					str = "Retornar\nao planeta";
					wait = other.wait * (other.items + 1);
					alpha = 0;
					add_y = other.add_y;
					fric_alpha = other.fric_alpha;
					clicked = function(){
				
						effect();
						create_transition(r_planet);
					}
				};
				
			}else{
			
				with(instance_create_depth(BW / 2 - _x, BH / 2 + _hei / 2 + _y, -6000, o_button)){
			
					str = "Recomeçar";
					wait = other.wait * (other.items + 1);
					alpha = 0;
					add_y = other.add_y;
					fric_alpha = other.fric_alpha;
					clicked = function(){
				
						effect();
						create_transition(room,, true);
					}
				};
				with(instance_create_depth(BW / 2 + _x, BH / 2 + _hei / 2 + _y, -6000, o_button)){
			
					str = "Retornar\nao planeta";
					wait = other.wait * (other.items + 1);
					alpha = 0;
					add_y = other.add_y;
					fric_alpha = other.fric_alpha;
					clicked = function(){
				
						effect();
						create_transition(r_planet);
					}
				};
			}
			
			frase = lose_frase[irandom(array_length(lose_frase) -  1)];
			
			button = false;
		}
	
		draw_sprite_ext(s_gradient, 0, 0, 0, 1, 1, 0, c_white, .7 * gradient_alpha);
	
		surface_set_target(surf_panel);
	
		draw_clear_alpha(c_black, 0);
	
		var _xsc = _wid / _spr_wid;
		var _ysc = _hei / _spr_wid;
	
		var _x = BW / 2;
		var _y = BH / 2;

		draw_sprite_ext(s_panel, 0, _x, _y, _xsc, _ysc, 0, c_white, 1);

		gpu_set_colourwriteenable(1, 1, 1, 0);

		var _spr = s_gradient;
		var _spr_wid = sprite_get_width(_spr);
		var _spr_hei = sprite_get_height(_spr);

		var _xsc = (_wid + 2) / _spr_wid;
		var _ysc = (_hei + 2) / _spr_hei;

		draw_sprite_ext(s_gradient, 0, _x - _wid / 2, _y -_hei / 2, _xsc, _ysc, 0, c_white, .8);

		gpu_set_colourwriteenable(1, 1, 1, 1);

		surface_reset_target();

		draw_set_halign(-1);
		draw_set_valign(-1);

		draw_set_halign(fa_center);
		draw_set_valign(fa_bottom);

		draw_perspective(BW / 2, BH / 2, 1, 1, 0, 0, 0, function(){
		
			for(var i = 0; i < items; i++){
			
				if(texts[i].x-- < 0) texts[i].y = lerp(texts[i].y, 1, fric_alpha);
			}
		
			var _wid = 184;
			var _hei = 220;
	
			draw_surface_ext(surf_panel, -BW / 2, -BH / 2 + (add_y * (1 - gradient_alpha)), 1, 1, 0, c_white, gradient_alpha);
	
			var _title_margin = -_hei / 2 + 34;
		
			draw_set_alpha(texts[0].y);
		
			draw_text_shadow(0, _title_margin + (add_y * (1 - texts[0].y)), "[wave]--DERROTA!--", 2, 2, 0);
	
			draw_set_valign(fa_top);
	
			var _subtitle_margin = _title_margin + 2;
	
			draw_set_alpha(texts[1].y);
		
			draw_text_shadow(0, _subtitle_margin + (add_y * (1 - texts[1].y)), frase, 1, 1, 0);
	
			var _desc_margin = _subtitle_margin + 20;
	
			draw_set_alpha(texts[2].y);
		
			draw_text_shadow(0, _desc_margin + (add_y * (1 - texts[2].y)), "Recursos coletados:", 1, 1, 0);
		
			var _amount = array_length(panel_coins);
			var _amt = floor(_amount / 2);
			var _spacement = 22;
			var _y = _amount % 2 == 0 ? -_spacement / 2 * _amt : -_spacement * _amt;
			var _margin = 8;
		
			draw_set_halign(fa_left);
			draw_set_valign(fa_middle);
		
			draw_set_alpha(texts[3].y);
		
			for(var i = 0; i < _amount; i++){
			
				draw_sprite(panel_coins[i].sprite, 0, -6, _margin + _y + (add_y * (1 - texts[3].y)));
			
				draw_text_shadow(0, _margin + _y + (add_y * (1 - texts[3].y)), "x" + string(panel_coins[i].amount), 1, 1, 0);
			
				_y += _spacement;
			}
		
			draw_set_alpha(1);
		});

		draw_set_halign(-1);
		draw_set_valign(-1);
	}else{
		
		if(frase_step){
			
			frase = win_frase[irandom(array_length(win_frase) -  1)];
			frase_step = false;
		}
		
		var _c = instance_create_layer(random(BW), -8, "PARTICLE_GUI", o_particle_gui_confetti);
		with(_c){
				
			spd = 1.2;
			dir = 90 + random_range(-45, 45);
			fric = .994;
			grav = .025;
			hsp = lengthdir_x(spd, dir);
			vsp = lengthdir_y(spd, dir);
				
			deathtime = random_range(120, 180);
		}
		
		fric_alpha = .07;
		gradient_alpha = lerp(gradient_alpha, 1, fric_alpha);
		wait -= 1;
		if(wait < 0) subtitle_alpha = lerp(subtitle_alpha, 1, fric_alpha);
		draw_sprite_ext(s_gradient, 0, 0, BH, 1, -1, 0, c_white, .5 * gradient_alpha);
	
		draw_set_halign(fa_center);
		draw_set_valign(fa_top);
		
		draw_text_shadow(BW / 2, -32 + (96 * subtitle_alpha), "[wave]-" + frase + "-", 1, 1, 0);
		
		draw_set_valign(fa_bottom);
		
		draw_text_shadow(BW / 2, -32 + (96 * gradient_alpha), "[wave]--Estágio concluído--", 2, 2, 0);
		
		draw_set_halign(-1);
		draw_set_valign(-1);
	}
}