event_inherited();
depth = -y;
int_x = -14;
int_y = -42;
delay = 0;
max_delay = 30;

amount = 0;

cash = noone;
sprite = s_cookie_cat_coin;	
cash_amount = 0;	
pitch = 0;
frames = 0;
clicked = function(){
	if(cash != noone){
		
		frames++;
		delay++;
	
		if(delay >= max_delay){
			global.shopped = true;
			cash.amount--;
			
				var _l = instance_create_depth(x + int_x + 25, y + int_y - 20, depth - 1, o_lapis_coin);
				_l.max_spd = random_range(3.2, 3.8);
				_l.spd = _l.max_spd;
				_l.value = value;
			
			delay = 0;
			amount += value;
			max_delay = max(max_delay - 1, 1);
			
			if(frames >= 5){
				
				audio_stop_sound(snd_upgrade_buy);
				audio_play_sound(snd_upgrade_buy, 100, false,,, 1 + min(pitch, .7));
				frames = 0;
			}
			
			pitch += .05;
		}
	}
}

pressed = false;