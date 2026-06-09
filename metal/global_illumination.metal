#include <metal_stdlib>
using namespace metal;

// Indirect bounce (simplified one-bounce)
float3 gi(float3 pos, float3 N) {
    float3 indirect = float3(0);
    for (int i = 0; i < rayCount; ++i)
        indirect += traceDiffuseBounce(pos, N, randDir());  // <-- bounced light
    return indirect / rayCount;
}
