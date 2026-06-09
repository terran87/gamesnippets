# Mass-spring or particle mesh deformation
def soft_body_step(SoftBody& sb, float dt):
    for p in sb.particles:
        vec3 force = vec3(0, -9.8f, 0)
        for s in p.springs:  # <-- deformable
            p.vel += force * p.invMass * dt
            p.pos += p.vel * dt
