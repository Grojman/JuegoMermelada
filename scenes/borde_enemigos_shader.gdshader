shader_type canvas_item;

uniform vec4 outline_color : source_color = vec4(1.0, 1.0, 1.0, 1.0);
uniform float width : hint_range(0.0, 10.0) = 1.0; // grosor en píxeles de la textura

void fragment() {
		vec4 col = COLOR; // color original del sprite (ya incluye modulate)
		vec2 px = TEXTURE_PIXEL_SIZE * width;

		// Mira los 8 píxeles vecinos: si alguno es opaco, este píxel es borde
		float a = 0.0;
		a = max(a, texture(TEXTURE, UV + vec2( px.x, 0.0)).a);
		a = max(a, texture(TEXTURE, UV + vec2(-px.x, 0.0)).a);
		a = max(a, texture(TEXTURE, UV + vec2(0.0,  px.y)).a);
		a = max(a, texture(TEXTURE, UV + vec2(0.0, -px.y)).a);
		a = max(a, texture(TEXTURE, UV + px).a);
		a = max(a, texture(TEXTURE, UV - px).a);
		a = max(a, texture(TEXTURE, UV + vec2( px.x, -px.y)).a);
		a = max(a, texture(TEXTURE, UV + vec2(-px.x,  px.y)).a);

		vec4 outline = vec4(outline_color.rgb, a * outline_color.a);
		// Donde el sprite es opaco se queda el sprite; donde es transparente, el borde
		COLOR = mix(outline, col, col.a);
}
