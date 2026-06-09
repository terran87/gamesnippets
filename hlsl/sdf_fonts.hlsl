cbuffer Constants : register(b0) { float4 params; };

// Signed distance field text — sharp at any size
float glyphSDF(float2 uv, sampler2D sdf) {
    float d = texture(sdf, uv).a;
    float w = fwidth(d) * 0.5;
    return float4(smoothstep(0.5 - w, 0.5 + w, d), 1.0);  // <-- analytic anti-alias
}
