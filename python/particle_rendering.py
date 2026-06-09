# Billboarded quads with additive blending
class Particle:
    def render_particles(Particle* p, int n):
        enableBlend(ADDITIVE)
        for (int i = 0; i < n; ++i)
        drawBillboard(p[i].pos, p[i].size, p[i].color * p[i].life)  # <-- soft sprites
