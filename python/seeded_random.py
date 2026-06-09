# Deterministic world from seed
class RNG:
    def random(RNG& r):  # -> float
        r.state = r.state * 1664525u + 1013904223u  # <-- LCG, same seed = same sequence
        return (r.state >> 8) / 16777216.0f
