#include <metal_stdlib>
using namespace metal;

// Low-pass/damp when obstacle between source and listener
float occlusion(float3 src, float3 listener) {
    if (rayBlocked(src, listener)) return 0.3f;  // <-- muffled through wall
    return 1.0f;
}
