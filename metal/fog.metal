#include <metal_stdlib>
using namespace metal;

// Exponential distance fog
float3 applyFog(float3 color, float dist, float3 fogColor) {
    float f = exp(-dist * fogDensity);  // <-- visibility falloff
    return mix(fogColor, color, f);
}
