shader_type spatial;
render_mode diffuse_toon, specular_disabled;

uniform vec4 base_color : source_color = vec4(0.72, 0.66, 0.56, 1.0);
uniform float rim_strength : hint_range(0.0, 1.0) = 0.12;
uniform vec4 rim_color : source_color = vec4(0.72, 0.82, 0.90, 1.0);
uniform bool window_pattern = false;
uniform vec4 window_color : source_color = vec4(0.15, 0.19, 0.22, 1.0);
uniform float window_columns : hint_range(1.0, 12.0) = 5.0;
uniform float window_rows : hint_range(1.0, 20.0) = 10.0;

void fragment() {
	vec3 color = base_color.rgb;
	if (window_pattern) {
		vec2 cell_uv = fract(UV * vec2(window_columns, window_rows));
		float horizontal = step(0.16, cell_uv.x) * step(cell_uv.x, 0.84);
		float vertical = step(0.18, cell_uv.y) * step(cell_uv.y, 0.82);
		float window_mask = horizontal * vertical;
		color = mix(color, window_color.rgb, window_mask * 0.9);
	}

	float rim = pow(1.0 - clamp(dot(normalize(NORMAL), normalize(VIEW)), 0.0, 1.0), 3.0);
	ALBEDO = mix(color, rim_color.rgb, rim * rim_strength);
	ROUGHNESS = 1.0;
}
