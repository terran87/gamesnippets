cbuffer Constants : register(b0) { float4 params; };

// Blend vertex positions by weight
float3 morph(float3 base, float3 target[], float weight[], int count) {
    float3 p = base;
    for (int i = 0; i < count; ++i)
        p += (target[i] - base) * weight[i];  // <-- shape blend
    return float4(p, 1.0);
}
