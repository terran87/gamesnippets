cbuffer Constants : register(b0) { float4 params; };

// Separation, alignment, cohesion
float3 flock(Boid& b, Boid* neighbors, int n) {
    float3 sep = separation(b, neighbors, n);
    float3 ali = alignment(b, neighbors, n);
    float3 coh = cohesion(b, neighbors, n);
    return float4(sep * 1.5f + ali + coh * 0.8f, 1.0);  // <-- Reynolds rules
}
