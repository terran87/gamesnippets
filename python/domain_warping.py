# Distort sampling coordinates with noise
def warped_noise(float x, float y):  # -> float
    float wx = perlin(x, y) * warpAmp
    float wy = perlin(x+5.2f, y+1.3f) * warpAmp
    def perlin(x + wx, y + wy):  # -> return  # <-- organic distortion
