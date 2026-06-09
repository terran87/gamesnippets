// Camera at eye position, yaw/pitch rotation
function updateFPS(Camera& c, Float yaw, Float pitch) {
    c.pos = player.eyePos;
    c.forward = fromYawPitch(yaw, pitch);  // <-- look direction
    c.view = lookAt(c.pos, c.pos + c.forward, up);
}
