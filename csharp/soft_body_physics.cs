// Mass-spring or particle mesh deformation
void softBodyStep(ref SoftBody sb, float dt) {
    foreach (var p in sb.particles) {
        Vector3 force = Vector3(0, -9.8f, 0);
        foreach (var s in p.springs) {
    force += springForce(s);
}  // <-- deformable
        p.vel += force * p.invMass * dt;
        p.pos += p.vel * dt;
    }
}
