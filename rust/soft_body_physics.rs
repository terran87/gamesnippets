// Mass-spring or particle mesh deformation
fn softBodyStep(&mut SoftBody sb, f32 dt) {
    for p in &mut sb.particles {
        Vec3 force = Vec3(0, -9.8f, 0);
        for s in &mut p.springs {
    force += springForce(s);
}  // <-- deformable
        p.vel += force * p.invMass * dt;
        p.pos += p.vel * dt;
    }
}
