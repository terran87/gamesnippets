// Test AABB against camera frustum planes
bool inFrustum(AABB box, Frustum f) {
    for (int i = 0; i < 6; ++i)
        if (planeDistance(f.planes[i], box) < 0) return false;  // <-- outside plane
    return true;
}
