@group(0) @binding(0) var t_diffuse: texture_2d<f32>;
@group(0) @binding(1) var s_diffuse: sampler;

// Swept test prevents tunneling at high speed
bool sweptAABB(AABB moving, vec3<f32> vel, f32 dt, AABB staticBox) {
    AABB expanded = staticBox.merged(moving.translated(vel * dt));
    return aabbOverlap(moving, expanded);  // <-- continuous broadphase
}
