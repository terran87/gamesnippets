// Distort sampling coordinates with noise
Float warpedNoise(Float x, Float y) {
    Float wx = perlin(x, y) * warpAmp;
    Float wy = perlin(x+5.2f, y+1.3f) * warpAmp;
    return perlin(x + wx, y + wy);  // <-- organic distortion
}
