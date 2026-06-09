// Add Perlin/noise offset on hit/explosion
Vec3 cameraShake(f32 time, f32 intensity) {
    return { (noise(time*20)-0.5f)*intensity,
             (noise(time*25)-0.5f)*intensity, 0 };  // <-- procedural shake
}
