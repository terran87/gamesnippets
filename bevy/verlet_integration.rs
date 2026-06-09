// Position-based integration (stable for cloth/rope)
fn verlet(Particle& p, vec3 accel, f32 dt) {
    vec3 temp = p.pos;
    p.pos += p.pos - p.prevPos + accel * dt * dt;  // <-- Verlet step
    p.prevPos = temp;
}
