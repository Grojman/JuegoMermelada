shader_type canvas_item;

uniform vec4 color_tinte : source_color = vec4(1.0, 0.0, 0.0, 1.0);
uniform float brillo_minimo : hint_range(0.0, 1.0) = 0.55;
uniform float contraste : hint_range(0.0, 4.0) = 2.0;

void fragment() {
	vec4 tex = texture(TEXTURE, UV);
	float luz = dot(tex.rgb, vec3(0.299, 0.587, 0.114));
	COLOR = vec4(color_tinte.rgb * clamp(brillo_minimo + luz * contraste, 0.0, 1.0), tex.a * color_tinte.a);
}
