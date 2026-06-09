cbuffer Constants : register(b0) { float4 params; };

// Blur by circle of confusion from depth
float3 dof(sampler2D color, sampler2D depth, float2 uv, float focusDist) {
    float coc = abs(texture(depth, uv).r - focusDist) * blurScale;  // <-- defocus amount
    return float4(bokehBlur(color, uv, coc), 1.0);
}
