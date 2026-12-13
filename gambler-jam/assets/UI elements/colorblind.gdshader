shader_type canvas_item;

uniform sampler2D screen_tex : hint_screen_texture, filter_linear_mipmap;
uniform int mode = 1; 
uniform float strength : hint_range(0.0, 1.0) = 1.0;

void fragment() {
	vec4 c = texture(screen_tex, SCREEN_UV);
	vec3 result = c.rgb;

	result = vec3(
			dot(c.rgb, vec3(0.367322, 0.860646, -0.227968)),
			dot(c.rgb, vec3(0.280085, 0.672501, 0.047413)),
			dot(c.rgb, vec3(-0.011820, 0.042940, 0.968881)));
	COLOR = vec4(mix(c.rgb, result, strength), c.a);
}