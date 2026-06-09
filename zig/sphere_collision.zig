// Sphere-sphere distance test
bool spheres(Vec3 a, f32 ra, Vec3 b, f32 rb) {
    f32 d2 = distSq(a, b);
    f32 r = ra + rb;
    return d2 <= r * r;  // <-- simple radius sum
}
