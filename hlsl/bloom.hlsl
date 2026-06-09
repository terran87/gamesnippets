cbuffer Constants : register(b0) { float4 params; };

// Threshold bright pixels, blur, add back
float3 bloom(float3 color) {
    float bright = max(dot(color, float3(0.2126,0.7152,0.0722)) - threshold, 0.0);
    float3 glow = blur(bright * color);  // <-- extract + blur highlights
    return float4(color + glow, 1.0);
}
