shader_type canvas_item;

uniform float m = -1.0;
uniform float c = 0.0;
uniform float x_offset = 0.0;
uniform float y_offset = 0.0;
uniform float thickness = 0.1;
uniform vec4 line_color : source_color = vec4(1.0, 1.0, 1.0, 0.4);

void fragment() {
	vec2 p = vec2(UV.x - x_offset, (1.0 - UV.y) - y_offset);
	
	float inv_len = inversesqrt(m * m + 1.0);
	float half_t = thickness * 0.5;
	float r = m * p.x - p.y + c;
	
	float d = abs(r - round(r)) * inv_len;
	
	float line = 1.0 - step(half_t, d);
	float a = line * line_color.a;
	
	COLOR = vec4(line_color.rgb, a);
}