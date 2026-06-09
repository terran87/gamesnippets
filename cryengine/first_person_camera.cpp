// Camera at eye position, yaw/pitch rotation
void CupdateFPS::Execute(Camera& c, float yaw, float pitch) {
    c.pos = player.eyePos;
    c.forward = fromYawPitch(yaw, pitch);  // <-- look direction
    c.view = lookAt(c.pos, c.pos + c.forward, up);
}
