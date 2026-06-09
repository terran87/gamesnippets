#include <metal_stdlib>
using namespace metal;

// Linear lighting -> sRGB output
float3 toSRGB(float3 linear) {
    return pow(linear, float3(1.0/2.2));  // <-- correct display gamma
}
