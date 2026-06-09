// Layered noise octaves
f32 fbm(f32 x, f32 y, int octaves) {
    f32 amp = 1, freq = 1, sum = 0, norm = 0;
    for (int i = 0; i < octaves; ++i) {
        sum += perlin(x*freq, y*freq) * amp;  // <-- fractal sum
        norm += amp; amp *= 0.5f; freq *= 2.f;
    }
    return sum / norm;
}
