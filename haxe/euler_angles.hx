// Pitch/yaw/roll (simple but gimbal-prone)
mat4 fromEuler(Float pitch, Float yaw, Float roll) {
    return rotY(yaw) * rotX(pitch) * rotZ(roll);  // <-- Euler order matters
}
