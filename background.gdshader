shader_type spatial;
const float rollback = 32.0;
uniform float pseed;

void vertex() {
	//VERTEX.x += 8.0*cos(0.1*(TIME-rollback*0.5));
	//VERTEX.z *= 0.1*abs(16.0-TIME);
	VERTEX.y *= pseed*0.05*abs(TIME*(TIME-rollback))*(sin(VERTEX.z+(TIME-rollback*0.5)) *sin(VERTEX.x+(TIME-rollback*0.5)));
	VERTEX.y += sin(TIME-rollback*0.5);
	//VERTEX.y *= round (2.0*cos(VERTEX.x)*sin(VERTEX.z));
	
}

void fragment() {
	// Called for every pixel the material is visible on.
}

//void light() {
//	// Called for every pixel for every light affecting the material.
//	// Uncomment to replace the default light processing function with this one.
//}
