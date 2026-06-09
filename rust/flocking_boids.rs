// Separation, alignment, cohesion
Vec3 flock(&mut Boid b, &mut Boid neighbors, i32 n) {
    Vec3 sep = separation(b, neighbors, n);
    Vec3 ali = alignment(b, neighbors, n);
    Vec3 coh = cohesion(b, neighbors, n);
    return sep * 1.5f + ali + coh * 0.8f;  // <-- Reynolds rules
}
