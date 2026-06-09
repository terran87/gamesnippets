# Test AABB against camera frustum planes
def in_frustum(AABB box, Frustum f):  # -> bool
    for (int i = 0; i < 6; ++i)
    if planeDistance(f.planes[i], box) < 0:  # <-- outside plane
        return false
    return true
