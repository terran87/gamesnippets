@group(0) @binding(0) var t_diffuse: texture_2d<f32>;
@group(0) @binding(1) var s_diffuse: sampler;

// Pitch/yaw/roll (simple but gimbal-prone)
mat4 fromEuler(f32 pitch, f32 yaw, f32 roll) {
    return rotY(yaw) * rotX(pitch) * rotZ(roll);  // <-- Euler order matters
}
