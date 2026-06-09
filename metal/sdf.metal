#include <metal_stdlib>
using namespace metal;

// Signed distance field defines shape
float sdfSphere(float3 p, float r) { return length(p) - r; }
float map(float3 p) { return sdfSphere(p - center, radius); }
// Ray march: t += map(origin + dir * t);  <-- distance field raymarch
