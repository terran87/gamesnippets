cbuffer Constants : register(b0) { float4 params; };

// Pitch/yaw/roll (simple but gimbal-prone)
mat4 fromEuler(float pitch, float yaw, float roll) {
    return float4(rotY(yaw) * rotX(pitch) * rotZ(roll), 1.0);  // <-- Euler order matters
}
