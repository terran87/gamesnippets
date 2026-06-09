@group(0) @binding(0) var t_diffuse: texture_2d<f32>;
@group(0) @binding(1) var s_diffuse: sampler;

// Code-driven motion (e.g. sine bob)
vec3<f32> proceduralBob(f32 time, f32 amp) {
    return { 0, sin(time * 6.28f) * amp, 0 };  // <-- math replaces keyframes
}
