#include <metal_stdlib>
using namespace metal;

// Trace reflection ray in screen space
float3 ssr(float3 pos, float3 R, sampler2D depth) {
    for (int s = 0; s < maxSteps; ++s) {
        float3 p = pos + R * stepSize * s;
        float2 uv = project(p);
        if (p.z < sampleDepth(depth, uv)) return texture(color, uv).rgb;  // <-- hit
    }
    return fallbackEnv;
}
