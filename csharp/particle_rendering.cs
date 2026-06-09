// Billboarded quads with additive blending
struct Particle { Vector3 pos; float life, size; Vector4 color; };
void renderParticles(Particle p, int n) {
    enableBlend(ADDITIVE);
    for (int i = 0; i < n; ++i)
        drawBillboard(p[i].pos, p[i].size, p[i].color * p[i].life);  // <-- soft sprites
}
