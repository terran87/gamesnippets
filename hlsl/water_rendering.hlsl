cbuffer Constants : register(b0) { float4 params; };

// Animated UV + fresnel + reflection
float3 shadeWater(float3 N, float3 V, float3 refractCol, float3 reflectCol) {
    float fresnel = pow(1 - dot(N, V), 3.0);  // <-- edge reflection
    float2 uv = worldXZ * 0.1 + time * 0.02;
    N = perturbNormal(waveNormal(uv));
    return float4(lerp(refractCol, reflectCol, fresnel), 1.0);
}
