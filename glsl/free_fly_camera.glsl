// WASD + mouse fly camera (debug)
// CPU-side technique — pseudo-code in shader comment form
// void flyCamera(Camera& c, Input& in, float dt) {
//     c.pos += c.forward * in.moveZ * speed * dt;
//     c.pos += c.right   * in.moveX * speed * dt;  // <-- unconstrained movement
//     c.yaw += in.mouseDX * sens;
//     c.pitch += in.mouseDY * sens;
// }