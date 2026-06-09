// Separation, alignment, cohesion
Vector3 flock(ref Boid b, Boid neighbors, int n) {
    Vector3 sep = separation(b, neighbors, n);
    Vector3 ali = alignment(b, neighbors, n);
    Vector3 coh = cohesion(b, neighbors, n);
    return sep * 1.5f + ali + coh * 0.8f;  // <-- Reynolds rules
}
