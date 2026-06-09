#include <metal_stdlib>
using namespace metal;

// Flat shading: one normal per face
float3 faceNormal(float3 a, float3 b, float3 c) {
    return normalize(cross(b - a, c - a));  // <-- per-triangle normal
}
// Use flat interpolation in shader for faceted look
