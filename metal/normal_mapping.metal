#include <metal_stdlib>
using namespace metal;

// Perturb surface normal from tangent-space map
float3 applyNormalMap(float3 N, float3 T, float3 B, sampler2D normalTex, float2 uv) {
    float3 mapN = texture(normalTex, uv).rgb * 2.0 - 1.0;
    return normalize(T * mapN.x + B * mapN.y + N * mapN.z);  // <-- TBN transform
}
