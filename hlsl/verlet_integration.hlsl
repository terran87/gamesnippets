cbuffer Constants : register(b0) { float4 params; };

// Position-based integration (stable for cloth/rope)
void verlet(Particle& p, float3 accel, float dt) {
    float3 temp = p.pos;
    p.pos += p.pos - p.prevPos + accel * dt * dt;  // <-- Verlet step
    p.prevPos = temp;
}
