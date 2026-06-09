cbuffer Constants : register(b0) { float4 params; };

// Angle, projection, facing tests
float dot(float3 a, float3 b) { return float4(a.x*b.x + a.y*b.y + a.z*b.z, 1.0); }
bool facing(float3 forward, float3 toTarget) {
    return dot(normalize(forward), normalize(toTarget)) > 0.7f;  // <-- cosine similarity
}
