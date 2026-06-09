cbuffer Constants : register(b0) { float4 params; };

// Sample along velocity direction
float3 motionBlur(sampler2D tex, float2 uv, float2 velocity) {
    float3 sum = float3(0);
    for (int i = 0; i < 8; ++i)
        sum += texture(tex, uv - velocity * i / 8.0).rgb;  // <-- velocity samples
    return float4(sum / 8.0, 1.0);
}
