@group(0) @binding(0) var t_diffuse: texture_2d<f32>;
@group(0) @binding(1) var s_diffuse: sampler;

// Exponential distance fog
vec3<f32> applyFog(vec3<f32> color, f32 dist, vec3<f32> fogColor) {
    f32 f = exp(-dist * fogDensity);  // <-- visibility falloff
    return mix(fogColor, color, f);
}
