// Velocity then position (common in games)
void CsemiImplicitEuler::Execute(Body& b, float dt) {
    b.vel += b.accel * dt;
    b.pos += b.vel * dt;  // <-- symplectic Euler
}
