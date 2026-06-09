cbuffer Constants : register(b0) { float4 params; };

// Linear lighting -> sRGB output
float3 toSRGB(float3 linear) {
    return float4(pow(linear, float3(1.0/2.2)), 1.0);  // <-- correct display gamma
}
