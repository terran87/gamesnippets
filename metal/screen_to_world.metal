#include <metal_stdlib>
using namespace metal;

// Unproject screen coords to world ray/point
float3 screenToWorld(float sx, float sy, float depth, mat4 invVP) {
    float4 ndc = { sx*2-1, 1-sy*2, depth*2-1, 1 };
    float4 w = invVP * ndc;
    return w.xyz / w.w;  // <-- inverse projection
}
