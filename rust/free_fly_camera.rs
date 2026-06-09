// WASD + mouse fly camera (debug)
fn flyCamera(&mut Camera c, &mut Input in, f32 dt) {
    c.pos += c.forward * in.moveZ * speed * dt;
    c.pos += c.right   * in.moveX * speed * dt;  // <-- unconstrained movement
    c.yaw += in.mouseDX * sens;
    c.pitch += in.mouseDY * sens;
}
