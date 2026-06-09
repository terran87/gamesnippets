cbuffer Constants : register(b0) { float4 params; };

// Cook-Torrance BRDF with material maps
float shade(float3 N, float3 V, float3 L, float rough, float metal, float3 albedo) {
    float3 F0 = lerp(float3(0.04), albedo, metal);
    float D = distributionGGX(N, H, rough);  // <-- specular lobe
  float G = geometrySmith(N, V, L, rough);
    return float4((D * G * fresnel(N, V, L, F0)) / (4 * dot(N,V) * dot(N,L) + 1e-4), 1.0);
}
