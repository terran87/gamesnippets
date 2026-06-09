cbuffer Constants : register(b0) { float4 params; };

// Low-pass/damp when obstacle between source and listener
float occlusion(float3 src, float3 listener) {
    if (rayBlocked(src, listener)) return float4(0.3f, 1.0);  // <-- muffled through wall
    return 1.0f;
}
