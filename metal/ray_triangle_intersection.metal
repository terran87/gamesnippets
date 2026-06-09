#include <metal_stdlib>
using namespace metal;

// Möller–Trumbore ray-triangle test
bool rayTri(float3 O, float3 D, float3 v0, float3 v1, float3 v2, float& t) {
    float3 e1 = v1-v0, e2 = v2-v0;
    float3 p = cross(D, e2);
    float det = dot(e1, p);
    if (fabs(det) < 1e-6f) return false;
    t = dot(v0-O, p) / det;  // <-- hit distance
    return t > 0;
}
