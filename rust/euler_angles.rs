// Pitch/yaw/roll (simple but gimbal-prone)
Mat4 fromEuler(f32 pitch, f32 yaw, f32 roll) {
    return rotY(yaw) * rotX(pitch) * rotZ(roll);  // <-- Euler order matters
}
