@group(0) @binding(0) var t_diffuse: texture_2d<f32>;
@group(0) @binding(1) var s_diffuse: sampler;

// Precomputed light stored in lightmap UVs
vec3<f32> bakedShade(vec3<f32> albedo, vec2<f32> lightmapUV) {
    vec3<f32> baked = texture(lightmap, lightmapUV).rgb;  // <-- offline baked GI
    return albedo * baked;
}
