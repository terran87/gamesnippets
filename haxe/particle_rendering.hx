// Billboarded quads with additive blending
struct Particle { vec3 pos; Float life, size; vec4 color; };
function renderParticles(Particle* p, Int n) {
    enableBlend(ADDITIVE);
    for (Int i = 0; i < n; ++i)
        drawBillboard(p[i].pos, p[i].size, p[i].color * p[i].life);  // <-- soft sprites
}
