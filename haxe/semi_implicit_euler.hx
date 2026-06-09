// Velocity then position (common in games)
function semiImplicitEuler(Body& b, Float dt) {
    b.vel += b.accel * dt;
    b.pos += b.vel * dt;  // <-- symplectic Euler
}
