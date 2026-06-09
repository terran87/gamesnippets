#include <metal_stdlib>
using namespace metal;

// Add Perlin/noise offset on hit/explosion
float3 cameraShake(float time, float intensity) {
    return { (noise(time*20)-0.5f)*intensity,
             (noise(time*25)-0.5f)*intensity, 0 };  // <-- procedural shake
}
