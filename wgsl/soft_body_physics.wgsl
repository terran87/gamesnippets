@group(0) @binding(0) var t_diffuse: texture_2d<f32>;
@group(0) @binding(1) var s_diffuse: sampler;

// Mass-spring or particle mesh deformation
void softBodyStep(SoftBody& sb, f32 dt) {
    for (auto& p : sb.particles) {
        vec3<f32> force = vec3<f32>(0, -9.8f, 0);
        for (auto& s : p.springs) force += springForce(s);  // <-- deformable
        p.vel += force * p.invMass * dt;
        p.pos += p.vel * dt;
    }
}
