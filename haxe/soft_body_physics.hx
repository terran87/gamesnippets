// Mass-spring or particle mesh deformation
function softBodyStep(SoftBody& sb, Float dt) {
    for (p in sb.particles) {
        vec3 force = vec3(0, -9.8f, 0);
        for (s in p.springs) {
    force += springForce(s);
}  // <-- deformable
        p.vel += force * p.invMass * dt;
        p.pos += p.vel * dt;
    }
}
