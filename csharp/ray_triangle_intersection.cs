// Möller–Trumbore ray-triangle test
bool rayTri(Vector3 O, Vector3 D, Vector3 v0, Vector3 v1, Vector3 v2, ref float t) {
    Vector3 e1 = v1-v0, e2 = v2-v0;
    Vector3 p = cross(D, e2);
    float det = dot(e1, p);
    if (fabs(det) < 1e-6f) return false;
    t = dot(v0-O, p) / det;  // <-- hit distance
    return t > 0;
}
