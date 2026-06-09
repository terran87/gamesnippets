#include <metal_stdlib>
using namespace metal;

// Precomputed light stored in lightmap UVs
float3 bakedShade(float3 albedo, float2 lightmapUV) {
    float3 baked = texture(lightmap, lightmapUV).rgb;  // <-- offline baked GI
    return albedo * baked;
}
