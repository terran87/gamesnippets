// Position-based integration (stable for cloth/rope)
fn verlet(&mut Particle p, Vec3 accel, f32 dt) {
    Vec3 temp = p.pos;
    p.pos += p.pos - p.prevPos + accel * dt * dt;  // <-- Verlet step
    p.prevPos = temp;
}
