// Position-based integration (stable for cloth/rope)
void verlet(ref Particle p, Vector3 accel, float dt) {
    Vector3 temp = p.pos;
    p.pos += p.pos - p.prevPos + accel * dt * dt;  // <-- Verlet step
    p.prevPos = temp;
}
