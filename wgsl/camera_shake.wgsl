@group(0) @binding(0) var t_diffuse: texture_2d<f32>;
@group(0) @binding(1) var s_diffuse: sampler;

// Add Perlin/noise offset on hit/explosion
vec3<f32> cameraShake(f32 time, f32 intensity) {
    return { (noise(time*20)-0.5f)*intensity,
             (noise(time*25)-0.5f)*intensity, 0 };  // <-- procedural shake
}
