// Camera at eye position, yaw/pitch rotation
// CPU-side technique — pseudo-code in shader comment form
// void updateFPS(Camera& c, float yaw, float pitch) {
//     c.pos = player.eyePos;
//     c.forward = fromYawPitch(yaw, pitch);  // <-- look direction
//     c.view = lookAt(c.pos, c.pos + c.forward, up);
// }