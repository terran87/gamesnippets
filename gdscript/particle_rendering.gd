# Billboarded quads with additive blending
class Particle { vec3 pos; float life, size; vec4 color; }:
	func render_particles(Particle* p, int n) -> void:
		enableBlend(ADDITIVE)
		for (int i = 0; i < n; ++i)
		drawBillboard(p[i].pos, p[i].size, p[i].color * p[i].life)  # <-- soft sprites
