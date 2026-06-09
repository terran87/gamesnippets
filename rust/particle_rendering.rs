// Billboarded quads with additive blending
struct Particle { Vec3 pos; f32 life, size; Vec4 color; };
fn renderParticles(&mut Particle p, i32 n) {
    enableBlend(ADDITIVE);
    for (i32 i = 0; i < n; ++i)
        drawBillboard(p[i].pos, p[i].size, p[i].color * p[i].life);  // <-- soft sprites
}
