cbuffer Constants : register(b0) { float4 params; };

// Exponential distance fog
float3 applyFog(float3 color, float dist, float3 fogColor) {
    float f = exp(-dist * fogDensity);  // <-- visibility falloff
    return float4(lerp(fogColor, color, f), 1.0);
}
