@group(0) @binding(0) var t_diffuse: texture_2d<f32>;
@group(0) @binding(1) var s_diffuse: sampler;

// Blend cubemaps from nearby probes
vec3<f32> reflectionProbe(vec3<f32> pos, vec3<f32> R) {
    int a, b; f32 blend;
    selectProbes(pos, a, b, blend);
    return mix(texture(probes[a], R), texture(probes[b], R), blend);  // <-- env blend
}
