#include <metal_stdlib>
using namespace metal;

// Cook-Torrance BRDF with material maps
fragment float4 shade(\1 [[stage_in]]) {
    float3 F0 = mix(float3(0.04), albedo, metal);
    float D = distributionGGX(N, H, rough);  // <-- specular lobe
  float G = geometrySmith(N, V, L, rough);
    return (D * G * fresnel(N, V, L, F0)) / (4 * dot(N,V) * dot(N,L) + 1e-4);
}
