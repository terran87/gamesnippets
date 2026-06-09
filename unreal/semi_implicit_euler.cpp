// Velocity then position (common in games)
void UsemiImplicitEuler::Run(Body& b, float dt) {
    b.vel += b.accel * dt;
    b.pos += b.vel * dt;  // <-- symplectic Euler
}
