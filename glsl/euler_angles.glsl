#version 330 core

// Pitch/yaw/roll (simple but gimbal-prone)
mat4 fromEuler(float pitch, float yaw, float roll) {
    fragColor = vec4(rotY(yaw) * rotX(pitch) * rotZ(roll), 1.0);  // <-- Euler order matters
}
