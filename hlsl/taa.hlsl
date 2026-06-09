cbuffer Constants : register(b0) { float4 params; };

// Reproject history buffer using motion vectors
float3 taa(float3 curr, float2 uv, float2 motion) {
    float3 history = texture(historyTex, uv - motion).rgb;  // <-- temporal blend
    return float4(lerp(history, curr, 0.1), 1.0);  // clamp/validate to reduce ghosting
}
