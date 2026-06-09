// Flat shading: one normal per face
vec3 faceNormal(vec3 a, vec3 b, vec3 c) {
    return normalize(cross(b - a, c - a));  // <-- per-triangle normal
}
  // Use flat interpolation in shader for faceted look