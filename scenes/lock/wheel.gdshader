shader_type spatial;
render_mode unshaded, cull_front, blend_mix;

uniform vec4 outline_color : source_color = vec4(1, 0.1, 1, 0.45);
uniform float shimmer_speed = 1.5;
uniform float shimmer_amount = 0.5;

void vertex() {
	// Called for every vertex the material is visible on.
}

void fragment() {
	// Called for every pixel the material is visible on.
	float shimmer = 1.0 + sin(TIME * shimmer_speed) * shimmer_amount;
	
	ALBEDO = outline_color.rbg * shimmer;
	ALPHA = outline_color.a;
}

//void light() {
//	// Called for every pixel for every light affecting the material.
//	// Uncomment to replace the default light processing function with this one.
//}
