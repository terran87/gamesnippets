#include <metal_stdlib>
using namespace metal;

// Separation, alignment, cohesion
float3 flock(Boid& b, Boid* neighbors, int n) {
    float3 sep = separation(b, neighbors, n);
    float3 ali = alignment(b, neighbors, n);
    float3 coh = cohesion(b, neighbors, n);
    return sep * 1.5f + ali + coh * 0.8f;  // <-- Reynolds rules
}
