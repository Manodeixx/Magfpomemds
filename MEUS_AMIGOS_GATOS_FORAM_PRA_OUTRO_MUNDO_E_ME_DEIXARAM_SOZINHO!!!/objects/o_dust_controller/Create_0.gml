
// --- SPAWNING
amount = 12;
margin = 64;

repeat(amount){
	
	var _x = random(BW + margin);
	var _y = random_range(16, BH - 16);
	
	instance_create_layer(_x, _y, "PARTICLE", o_particle_dust);
}