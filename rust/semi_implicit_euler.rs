// Velocity then position (common in games)
fn semiImplicitEuler(&mut Body b, f32 dt) {
    b.vel += b.accel * dt;
    b.pos += b.vel * dt;  // <-- symplectic Euler
}
