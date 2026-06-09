@group(0) @binding(0) var t_diffuse: texture_2d<f32>;
@group(0) @binding(1) var s_diffuse: sampler;

// Exponential smoothing toward target
vec3<f32> smoothFollow(vec3<f32> current, vec3<f32> target, f32 smooth, f32 dt) {
    f32 t = 1.0f - exp(-smooth * dt);
    return lerp(current, target, t);  // <-- damped chase
}
