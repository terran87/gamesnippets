// WASD + mouse fly camera (debug)
function flyCamera(Camera& c, Input& in, Float dt) {
    c.pos += c.forward * in.moveZ * speed * dt;
    c.pos += c.right   * in.moveX * speed * dt;  // <-- unconstrained movement
    c.yaw += in.mouseDX * sens;
    c.pitch += in.mouseDY * sens;
}
