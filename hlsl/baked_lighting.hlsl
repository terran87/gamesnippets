cbuffer Constants : register(b0) { float4 params; };

// Precomputed light stored in lightmap UVs
float3 bakedShade(float3 albedo, float2 lightmapUV) {
    float3 baked = texture(lightmap, lightmapUV).rgb;  // <-- offline baked GI
    return float4(albedo * baked, 1.0);
}
