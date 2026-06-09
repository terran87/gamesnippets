#include <metal_stdlib>
using namespace metal;

// Ray/grid check for unobstructed view
bool hasLOS(float3 from, float3 to) {
    Ray r(from, normalize(to - from));
    float dist = length(to - from);
    return !raycastStatic(r, dist);  // <-- blocked by walls?
}
