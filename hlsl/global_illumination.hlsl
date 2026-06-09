cbuffer Constants : register(b0) { float4 params; };

// Indirect bounce (simplified one-bounce)
float3 gi(float3 pos, float3 N) {
    float3 indirect = float3(0);
    for (int i = 0; i < rayCount; ++i)
        indirect += traceDiffuseBounce(pos, N, randDir());  // <-- bounced light
    return float4(indirect / rayCount, 1.0);
}
