#include <metal_stdlib>
using namespace metal;

// Offset UV by height along view vector
float2 parallaxUV(float2 uv, float3 viewTan, sampler2D height) {
    float h = texture(height, uv).r;
    return uv - viewTan.xy * (h * heightScale);  // <-- fake depth
}
