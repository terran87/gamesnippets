// Precomputed light stored in lightmap UVs
Vector3 bakedShade(Vector3 albedo, Vector2 lightmapUV) {
    Vector3 baked = texture(lightmap, lightmapUV).rgb;  // <-- offline baked GI
    return albedo * baked;
}
