// Distort sampling coordinates with noise
f32 warpedNoise(f32 x, f32 y) {
    f32 wx = perlin(x, y) * warpAmp;
    f32 wy = perlin(x+5.2f, y+1.3f) * warpAmp;
    return perlin(x + wx, y + wy);  // <-- organic distortion
}
