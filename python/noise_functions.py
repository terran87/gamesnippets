# Generic noise utility for procedural content
def hash(int x, int y):  # -> float
    def value_noise(float x, float y):  # -> float  # <-- building block
