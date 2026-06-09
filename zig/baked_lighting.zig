// Precomputed light stored in lightmap UVs
Vec3 bakedShade(Vec3 albedo, Vec2 lightmapUV) {
    Vec3 baked = texture(lightmap, lightmapUV).rgb;  // <-- offline baked GI
    return albedo * baked;
}
