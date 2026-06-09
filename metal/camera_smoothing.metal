#include <metal_stdlib>
using namespace metal;

// Exponential smoothing toward target
float3 smoothFollow(float3 current, float3 target, float smooth, float dt) {
    float t = 1.0f - exp(-smooth * dt);
    return lerp(current, target, t);  // <-- damped chase
}
