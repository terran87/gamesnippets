@group(0) @binding(0) var t_diffuse: texture_2d<f32>;
@group(0) @binding(1) var s_diffuse: sampler;

// Animated UV + fresnel + reflection
vec3<f32> shadeWater(vec3<f32> N, vec3<f32> V, vec3<f32> refractCol, vec3<f32> reflectCol) {
    f32 fresnel = pow(1 - dot(N, V), 3.0);  // <-- edge reflection
    vec2<f32> uv = worldXZ * 0.1 + time * 0.02;
    N = perturbNormal(waveNormal(uv));
    return mix(refractCol, reflectCol, fresnel);
}
