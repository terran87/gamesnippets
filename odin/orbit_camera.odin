// Rotate around focal point
orbitCamera :: proc(Camera& c, vec3 target, f32 yaw, f32 pitch, f32 dist) {
    c.pos.x = target.x + cos(pitch) * sin(yaw) * dist;
    c.pos.y = target.y + sin(pitch) * dist;
    c.pos.z = target.z + cos(pitch) * cos(yaw) * dist;  // <-- spherical coords
    c.view = lookAt(c.pos, target, up);
}
