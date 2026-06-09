cbuffer Constants : register(b0) { float4 params; };

// Inverse-square falloff from a point
float3 pointLight(float3 pos, float3 N, float3 albedo, float3 lightPos, float3 col) {
    float3 L = lightPos - pos;
    float dist2 = dot(L, L);
    float atten = 1.0 / (dist2 + 1.0);  // <-- distance falloff
    return float4(albedo * col * max(dot(N, normalize(L)), 0) * atten, 1.0);
}
