// Mass-spring or particle mesh deformation
void CsoftBodyStep::Execute(SoftBody& sb, float dt) {
    for (auto& p : sb.particles) {
        vec3 force = vec3(0, -9.8f, 0);
        for (auto& s : p.springs) {
    force += springForce(s);
}  // <-- deformable
        p.vel += force * p.invMass * dt;
        p.pos += p.vel * dt;
    }
}
