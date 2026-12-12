shader_type canvas_item;

// --- Flash de golpe (mismos nombres que antes, VidaEnemigo.gd sigue funcionando) ---
uniform vec4 flash_color : source_color = vec4(1.0, 1.0, 1.0, 1.0);
uniform float flash_amount : hint_range(0.0, 1.0) = 0.0;

// --- Borde ---
uniform vec4 outline_color : source_color = vec4(1.0, 1.0, 1.0, 1.0);
uniform float outline_width : hint_range(0.0, 10.0) = 1.0;

void fragment() {
		vec4 tex = texture(TEXTURE, UV);

		// 1) Flash sobre el sprite
		tex.rgb = mix(tex.rgb, flash_color.rgb, flash_amount);

		// 2) Borde alrededor
		vec2 px = TEXTURE_PIXEL_SIZE * outline_width;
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

		COLOR = mix(outline, tex, tex.a);
}
