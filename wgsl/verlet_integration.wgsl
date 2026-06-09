@group(0) @binding(0) var t_diffuse: texture_2d<f32>;
@group(0) @binding(1) var s_diffuse: sampler;

// Position-based integration (stable for cloth/rope)
void verlet(Particle& p, vec3<f32> accel, f32 dt) {
    vec3<f32> temp = p.pos;
    p.pos += p.pos - p.prevPos + accel * dt * dt;  // <-- Verlet step
    p.prevPos = temp;
}
