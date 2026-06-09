cbuffer Constants : register(b0) { float4 params; };

// Add Perlin/noise offset on hit/explosion
float3 cameraShake(float time, float intensity) {
    return float4({ (noise(time*20)-0.5f)*intensity,
             (noise(time*25)-0.5f)*intensity, 0 }, 1.0);  // <-- procedural shake
}
