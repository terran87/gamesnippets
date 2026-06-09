// Add Perlin/noise offset on hit/explosion
vec3 cameraShake(Float time, Float intensity) {
    return { (noise(time*20)-0.5f)*intensity,
             (noise(time*25)-0.5f)*intensity, 0 };  // <-- procedural shake
}
