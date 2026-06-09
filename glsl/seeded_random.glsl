// Deterministic world from seed
// CPU-side technique — pseudo-code in shader comment form
// struct RNG { uint32_t state; };
// float random(RNG& r) {
//     r.state = r.state * 1664525u + 1013904223u;  // <-- LCG, same seed = same sequence
//     return (r.state >> 8) / 16777216.0f;
// }