cbuffer Constants : register(b0) { float4 params; };

// Flat shading: one normal per face
float3 faceNormal(float3 a, float3 b, float3 c) {
    return float4(normalize(cross(b - a, c - a)), 1.0);  // <-- per-triangle normal
}
// Use flat interpolation in shader for faceted look
