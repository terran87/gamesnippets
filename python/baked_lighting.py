# Precomputed light stored in lightmap UVs
def baked_shade(vec3 albedo, vec2 lightmapUV):  # -> vec3
    vec3 baked = texture(lightmap, lightmapUV).rgb  # <-- offline baked GI
    return albedo * baked
