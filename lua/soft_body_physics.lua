-- Mass-spring or particle mesh deformation
function softBodyStep(SoftBody& sb, float dt) 
    for _, p in ipairs(sb.particles) 
        vec3 force = vec3(0, -9.8f, 0);
        for _, s in ipairs(p.springs) 
    force += springForce(s);
  -- <-- deformable
        p.vel += force * p.invMass * dt;
        p.pos += p.vel * dt;
    
