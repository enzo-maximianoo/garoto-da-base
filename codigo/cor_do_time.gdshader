shader_type canvas_item;

// Troca o laranja da camisa (ou da torcida) pela cor do time escolhido.
uniform vec4 cor_time : source_color = vec4(1.0, 0.5, 0.0, 1.0);
uniform bool torcida = false;

vec3 rgb_hsv(vec3 c) {
	vec4 K = vec4(0.0, -1.0 / 3.0, 2.0 / 3.0, -1.0);
	vec4 p = mix(vec4(c.bg, K.wz), vec4(c.gb, K.xy), step(c.b, c.g));
	vec4 q = mix(vec4(p.xyw, c.r), vec4(c.r, p.yzx), step(p.x, c.r));
	float d = q.x - min(q.w, q.y);
	float e = 1.0e-10;
	return vec3(abs(q.z + (q.w - q.y) / (6.0 * d + e)), d / (q.x + e), q.x);
}

void fragment() {
	vec4 c = texture(TEXTURE, UV);
	bool laranja;
	if (torcida) {
		vec3 hsv = rgb_hsv(c.rgb);
		laranja = hsv.x > 0.0 && hsv.x < 0.13 && hsv.y > 0.45 && hsv.z > 0.3;
	} else {
		laranja = c.r > 0.45 && c.b < 0.12 && c.g > c.r * 0.25 && c.g < c.r * 0.62;
	}
	if (laranja) {
		float luz = (c.r * 0.6 + c.g * 0.4) / 0.75;
		c.rgb = clamp(cor_time.rgb * luz + vec3(0.06) * luz, 0.0, 1.0);
	}
	COLOR = c * COLOR;
}
