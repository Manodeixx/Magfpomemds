var _amt = instance_number(o_particle_ashe);

if(_amt < amount){
	
	repeat(amount - _amt){
	
		instance_create_layer(random(BW), random(BH), layer, o_particle_ashe);
	}
}