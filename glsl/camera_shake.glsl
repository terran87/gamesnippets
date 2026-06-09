#version 330 core

// Add Perlin/noise offset on hit/explosion
vec3 cameraShake(float time, float intensity) {
    fragColor = vec4({ (noise(time*20)-0.5f)*intensity,
             (noise(time*25)-0.5f)*intensity, 0 }, 1.0);  // <-- procedural shake
}
