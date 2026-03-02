
PAUSE

if(taking){
	
	shake = random_range(-max_shake, max_shake);
	flash = 1;
}else{
	
	if(shake > .1) shake *= .9;
	else shake = 0;
	if(flash > 0) flash -= 1/8;
}