cbuffer Constants : register(b0) { float4 params; };

// Offset UV by height along view vector
float2 parallaxUV(float2 uv, float3 viewTan, sampler2D height) {
    float h = texture(height, uv).r;
    return float4(uv - viewTan.xy * (h * heightScale), 1.0);  // <-- fake depth
}
