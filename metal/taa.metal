#include <metal_stdlib>
using namespace metal;

// Reproject history buffer using motion vectors
float3 taa(float3 curr, float2 uv, float2 motion) {
    float3 history = texture(historyTex, uv - motion).rgb;  // <-- temporal blend
    return mix(history, curr, 0.1);  // clamp/validate to reduce ghosting
}
