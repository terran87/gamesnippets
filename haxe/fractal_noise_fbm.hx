// Layered noise octaves
Float fbm(Float x, Float y, Int octaves) {
    Float amp = 1, freq = 1, sum = 0, norm = 0;
    for (Int i = 0; i < octaves; ++i) {
        sum += perlin(x*freq, y*freq) * amp;  // <-- fractal sum
        norm += amp; amp *= 0.5f; freq *= 2.f;
    }
    return sum / norm;
}
