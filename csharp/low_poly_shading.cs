// Flat shading: one normal per face
Vector3 faceNormal(Vector3 a, Vector3 b, Vector3 c) {
    return normalize(cross(b - a, c - a));  // <-- per-triangle normal
}
// Use flat interpolation in shader for faceted look
