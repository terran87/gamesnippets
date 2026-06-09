// Rotate around focal point
function orbitCamera(Camera& c, vec3 target, Float yaw, Float pitch, Float dist) {
    c.pos.x = target.x + cos(pitch) * sin(yaw) * dist;
    c.pos.y = target.y + sin(pitch) * dist;
    c.pos.z = target.z + cos(pitch) * cos(yaw) * dist;  // <-- spherical coords
    c.view = lookAt(c.pos, target, up);
}
