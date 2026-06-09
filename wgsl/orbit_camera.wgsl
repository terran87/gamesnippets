@group(0) @binding(0) var t_diffuse: texture_2d<f32>;
@group(0) @binding(1) var s_diffuse: sampler;

// Rotate around focal point
void orbitCamera(Camera& c, vec3<f32> target, f32 yaw, f32 pitch, f32 dist) {
    c.pos.x = target.x + cos(pitch) * sin(yaw) * dist;
    c.pos.y = target.y + sin(pitch) * dist;
    c.pos.z = target.z + cos(pitch) * cos(yaw) * dist;  // <-- spherical coords
    c.view = lookAt(c.pos, target, up);
}
