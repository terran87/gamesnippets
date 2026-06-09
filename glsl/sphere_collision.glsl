// Sphere-sphere distance test
// CPU-side technique — pseudo-code in shader comment form
// bool spheres(Vec3 a, float ra, Vec3 b, float rb) {
//     float d2 = distSq(a, b);
//     float r = ra + rb;
//     return d2 <= r * r;  // <-- simple radius sum
// }