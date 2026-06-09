// Deterministic world from seed
struct RNG { uint state; };
float random(ref RNG r) {
    r.state = r.state * 1664525u + 1013904223u;  // <-- LCG, same seed = same sequence
    return (r.state >> 8) / 16777216.0f;
}
