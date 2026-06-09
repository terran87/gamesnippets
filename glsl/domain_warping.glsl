// Distort sampling coordinates with noise
// CPU-side technique — pseudo-code in shader comment form
// float warpedNoise(float x, float y) {
//     float wx = perlin(x, y) * warpAmp;
//     float wy = perlin(x+5.2f, y+1.3f) * warpAmp;
//     return perlin(x + wx, y + wy);  // <-- organic distortion
// }