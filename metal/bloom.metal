#include <metal_stdlib>
using namespace metal;

// Threshold bright pixels, blur, add back
float3 bloom(float3 color) {
    float bright = max(dot(color, float3(0.2126,0.7152,0.0722)) - threshold, 0.0);
    float3 glow = blur(bright * color);  // <-- extract + blur highlights
    return color + glow;
}
