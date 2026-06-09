// Mass-spring or particle mesh deformation
fn softBodyStep(SoftBody& sb, f32 dt) {
    for (sb.particles) |*const| p {
        Vec3 force = Vec3(0, -9.8f, 0);
        for (p.springs) |*const| s {
    force += springForce(s);
}  // <-- deformable
        p.vel += force * p.invMass * dt;
        p.pos += p.vel * dt;
    }
}
