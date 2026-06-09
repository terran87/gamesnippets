#include <metal_stdlib>
using namespace metal;

// Seek/flee/arrive steering forces
float3 seek(float3 pos, float3 target, float3 vel, float maxSpeed) {
    float3 desired = normalize(target - pos) * maxSpeed;
    return desired - vel;  // <-- steering = desired - current
}
