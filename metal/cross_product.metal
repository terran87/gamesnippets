#include <metal_stdlib>
using namespace metal;

// Perpendicular vector / surface normal
float3 cross(float3 a, float3 b) {
    return { a.y*b.z - a.z*b.y, a.z*b.x - a.x*b.z, a.x*b.y - a.y*b.x };  // <-- normal from edges
}
