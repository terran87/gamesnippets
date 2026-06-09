#version 330 core

// Position-based integration (stable for cloth/rope)
void verlet(Particle& p, vec3 accel, float dt) {
    vec3 temp = p.pos;
    p.pos += p.pos - p.prevPos + accel * dt * dt;  // <-- Verlet step
    p.prevPos = temp;
}
