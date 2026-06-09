cbuffer Constants : register(b0) { float4 params; };

// Perpendicular vector / surface normal
float3 cross(float3 a, float3 b) {
    return float4({ a.y*b.z - a.z*b.y, a.z*b.x - a.x*b.z, a.x*b.y - a.y*b.x }, 1.0);  // <-- normal from edges
}
