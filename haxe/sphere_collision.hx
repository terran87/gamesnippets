// Sphere-sphere distance test
Bool spheres(Vec3 a, Float ra, Vec3 b, Float rb) {
    Float d2 = distSq(a, b);
    Float r = ra + rb;
    return d2 <= r * r;  // <-- simple radius sum
}
