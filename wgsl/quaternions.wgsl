@group(0) @binding(0) var t_diffuse: texture_2d<f32>;
@group(0) @binding(1) var s_diffuse: sampler;

// Rotation without gimbal lock
struct Quat { f32 x, y, z, w; };
Quat rotate(Quat q, vec3<f32> axis, f32 angle) {
    Quat dq = axisAngle(axis, angle);
    return normalize(mul(q, dq));  // <-- Hamilton product
}
