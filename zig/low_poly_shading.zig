// Flat shading: one normal per face
Vec3 faceNormal(Vec3 a, Vec3 b, Vec3 c) {
    return normalize(cross(b - a, c - a));  // <-- per-triangle normal
}
// Use flat interpolation in shader for faceted look
