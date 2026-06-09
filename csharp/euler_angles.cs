// Pitch/yaw/roll (simple but gimbal-prone)
Matrix4x4 fromEuler(float pitch, float yaw, float roll) {
    return rotY(yaw) * rotX(pitch) * rotZ(roll);  // <-- Euler order matters
}
