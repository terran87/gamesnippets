// Billboarded quads with additive blending
struct Particle { vec3 pos; f32 life, size; vec4 color; };
renderParticles :: proc(Particle* p, int n) {
    enableBlend(ADDITIVE);
    for (int i = 0; i < n; ++i)
        drawBillboard(p[i].pos, p[i].size, p[i].color * p[i].life);  // <-- soft sprites
}
