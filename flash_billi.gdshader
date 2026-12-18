shader_type canvas_item;

uniform float flash_blanc = 0.0;

void fragment() {
	COLOR.rgb = mix(COLOR.rgb, vec3(1.0), flash_blanc);
}
