// Camera at eye position, yaw/pitch rotation
fn updateFPS(&mut Camera c, f32 yaw, f32 pitch) {
    c.pos = player.eyePos;
    c.forward = fromYawPitch(yaw, pitch);  // <-- look direction
    c.view = lookAt(c.pos, c.pos + c.forward, up);
}
