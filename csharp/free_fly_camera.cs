// WASD + mouse fly camera (debug)
void flyCamera(ref Camera c, ref Input in, float dt) {
    c.pos += c.forward * in.moveZ * speed * dt;
    c.pos += c.right   * in.moveX * speed * dt;  // <-- unconstrained movement
    c.yaw += in.mouseDX * sens;
    c.pitch += in.mouseDY * sens;
}
