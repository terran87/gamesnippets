#include <metal_stdlib>
using namespace metal;

// Blend vertex positions by weight
float3 morph(float3 base, float3 target[], float weight[], int count) {
    float3 p = base;
    for (int i = 0; i < count; ++i)
        p += (target[i] - base) * weight[i];  // <-- shape blend
    return p;
}
