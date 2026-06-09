#include <metal_stdlib>
using namespace metal;

// Parallel rays from infinite distance (sun)
struct DirLight { float3 direction, color; };
float3 shadeDir(float3 N, float3 albedo, DirLight L) {
    float ndotl = max(dot(N, normalize(-L.direction)), 0.0);  // <-- sun term
    return albedo * L.color * ndotl;
}
