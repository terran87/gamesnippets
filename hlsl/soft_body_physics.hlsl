cbuffer Constants : register(b0) { float4 params; };

// Mass-spring or particle mesh deformation
void softBodyStep(SoftBody& sb, float dt) {
    for (auto& p : sb.particles) {
        float3 force = float3(0, -9.8f, 0);
        for (auto& s : p.springs) force += springForce(s);  // <-- deformable
        p.vel += force * p.invMass * dt;
        p.pos += p.vel * dt;
    }
}
