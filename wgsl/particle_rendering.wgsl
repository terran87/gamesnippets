@group(0) @binding(0) var t_diffuse: texture_2d<f32>;
@group(0) @binding(1) var s_diffuse: sampler;

// Billboarded quads with additive blending
struct Particle { vec3<f32> pos; f32 life, size; vec4<f32> color; };
void renderParticles(Particle* p, int n) {
    enableBlend(ADDITIVE);
    for (int i = 0; i < n; ++i)
        drawBillboard(p[i].pos, p[i].size, p[i].color * p[i].life);  // <-- soft sprites
}
