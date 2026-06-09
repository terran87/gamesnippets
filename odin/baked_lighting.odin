// Precomputed light stored in lightmap UVs
vec3 bakedShade(vec3 albedo, vec2 lightmapUV) {
    vec3 baked = texture(lightmap, lightmapUV).rgb;  // <-- offline baked GI
    return albedo * baked;
}
