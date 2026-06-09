@group(0) @binding(0) var t_diffuse: texture_2d<f32>;
@group(0) @binding(1) var s_diffuse: sampler;

// Seek/flee/arrive steering forces
vec3<f32> seek(vec3<f32> pos, vec3<f32> target, vec3<f32> vel, f32 maxSpeed) {
    vec3<f32> desired = normalize(target - pos) * maxSpeed;
    return desired - vel;  // <-- steering = desired - current
}
