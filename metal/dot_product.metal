#include <metal_stdlib>
using namespace metal;

// Angle, projection, facing tests
float dot(float3 a, float3 b) { return a.x*b.x + a.y*b.y + a.z*b.z; }
bool facing(float3 forward, float3 toTarget) {
    return dot(normalize(forward), normalize(toTarget)) > 0.7f;  // <-- cosine similarity
}
