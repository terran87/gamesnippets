// Position-based integration (stable for cloth/rope)
function verlet(Particle& p, vec3 accel, Float dt) {
    vec3 temp = p.pos;
    p.pos += p.pos - p.prevPos + accel * dt * dt;  // <-- Verlet step
    p.prevPos = temp;
}
