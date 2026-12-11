shader_type canvas_item;

uniform sampler2D segunda_textura : filter_nearest;
uniform bool usar_segunda = false;
uniform bool diagonal = true;
uniform float oscuridad : hint_range(0.0, 1.0) = 0.0;

void fragment() {
    vec4 c = texture(TEXTURE, UV);          // primera imagen (la textura normal del TextureRect)
    if (usar_segunda) {
        bool mitad2 = diagonal ? (UV.x + UV.y > 1.0) : (UV.y > 0.5);
        if (mitad2) c = texture(segunda_textura, UV);
    }
    c.rgb *= 1.0 - oscuridad;               // filtro oscuro
    COLOR = c;
}