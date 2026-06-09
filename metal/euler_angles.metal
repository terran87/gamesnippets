#include <metal_stdlib>
using namespace metal;

// Pitch/yaw/roll (simple but gimbal-prone)
mat4 fromEuler(float pitch, float yaw, float roll) {
    return rotY(yaw) * rotX(pitch) * rotZ(roll);  // <-- Euler order matters
}
