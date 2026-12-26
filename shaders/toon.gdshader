shader_type spatial;
render_mode diffuse_toon, specular_disabled;

uniform vec4 base_color : source_color = vec4(0.72, 0.66, 0.56, 1.0);
uniform float rim_strength : hint_range(0.0, 1.0) = 0.12;
uniform vec4 rim_color : source_color = vec4(0.72, 0.82, 0.90, 1.0);
uniform bool window_pattern = false;
uniform vec4 window_color : source_color = vec4(0.15, 0.19, 0.22, 1.0);
uniform float window_columns : hint_range(1.0, 12.0) = 4.0;
uniform float window_rows : hint_range(1.0, 20.0) = 8.0;
uniform bool stone_base = false;
uniform vec4 stone_color : source_color = vec4(0.30, 0.25, 0.20, 1.0);
uniform bool timber_beams = false;
uniform vec4 timber_color : source_color = vec4(0.25, 0.15, 0.09, 1.0);
uniform bool roof_tiles = false;
uniform vec4 tile_color : source_color = vec4(0.23, 0.12, 0.09, 1.0);

void fragment() {
	vec3 color = base_color.rgb;
	if (window_pattern) {
		vec2 cell_uv = fract(UV * vec2(window_columns, window_rows));
		float narrow_opening = step(abs(cell_uv.x - 0.5), 0.19);
		float lower_window = step(0.14, cell_uv.y) * (1.0 - step(0.77, cell_uv.y));
		float arch_cap = step(0.77, cell_uv.y) * step(abs(cell_uv.x - 0.5), 0.19 - (cell_uv.y - 0.77) * 0.9);
		float window_mask = narrow_opening * (lower_window + arch_cap);
		color = mix(color, window_color.rgb, clamp(window_mask, 0.0, 1.0) * 0.94);
	}
	if (stone_base) {
		float base_mask = 1.0 - smoothstep(0.105, 0.125, UV.y);
		color = mix(color, stone_color.rgb, base_mask);
	}
	if (timber_beams) {
		float vertical_beam = 1.0 - smoothstep(0.018, 0.032, abs(fract(UV.x * 4.0) - 0.5));
		float horizontal_beam = 1.0 - smoothstep(0.012, 0.024, abs(fract(UV.y * 8.0) - 0.5));
		float beam_mask = max(vertical_beam * 0.72, horizontal_beam * 0.62);
		color = mix(color, timber_color.rgb, beam_mask);
	}
	if (roof_tiles) {
		vec2 tile_uv = UV * vec2(9.0, 18.0);
		vec2 tile_grid = abs(fract(tile_uv) - vec2(0.5));
		float tile_lines = max(step(0.475, tile_grid.x), step(0.475, tile_grid.y));
		color = mix(color, tile_color.rgb, tile_lines * 0.42);
	}

	float rim = pow(1.0 - clamp(dot(normalize(NORMAL), normalize(VIEW)), 0.0, 1.0), 3.0);
	ALBEDO = mix(color, rim_color.rgb, rim * rim_strength);
	ROUGHNESS = 1.0;
}
