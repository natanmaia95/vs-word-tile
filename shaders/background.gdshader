shader_type canvas_item;
uniform sampler2D background_image;
uniform vec4 color_a:source_color;
uniform vec4 color_b:source_color;
uniform int steps = 5;
uniform float gap = .1;
uniform float texture_scale = .1;
uniform vec2 texture_scroll_speed = vec2(0,1);
void vertex() {
	// Called for every vertex the material is visible on.
}

void fragment() {
	// Called for every pixel the material is visible on.
	vec2 uv = FRAGCOORD.xy * texture_scale;
	uv.x += sin(uv.y*PI-TIME*.3)*.1;
	uv += TIME * texture_scroll_speed;
	uv = fract(uv);
	
	float mask = texture(background_image, uv).r;
	for (int i = 0; i< steps-1; i++) {
		float y = float(i)/float(steps*3);
		mask += texture(background_image, fract(uv+vec2(0,y))).r;
	}
	mask /= float(steps);
	COLOR = mix(color_a, color_b, mask);
}

//void light() {
//	// Called for every pixel for every light affecting the CanvasItem.
//	// Uncomment to replace the default light processing function with this one.
//}
