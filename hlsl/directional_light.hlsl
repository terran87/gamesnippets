cbuffer Constants : register(b0) { float4 params; };

// Parallel rays from infinite distance (sun)
struct DirLight { float3 direction, color; };
float3 shadeDir(float3 N, float3 albedo, DirLight L) {
    float ndotl = max(dot(N, normalize(-L.direction)), 0.0);  // <-- sun term
    return float4(albedo * L.color * ndotl, 1.0);
}
