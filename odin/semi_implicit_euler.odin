// Velocity then position (common in games)
semiImplicitEuler :: proc(Body& b, f32 dt) {
    b.vel += b.accel * dt;
    b.pos += b.vel * dt;  // <-- symplectic Euler
}
