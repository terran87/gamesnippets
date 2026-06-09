# Compare bounding rect against hierarchical depth
def hi_z_visible(AABB box, HiZBuffer& hiz):  # -> bool
    Rect screenRect = projectAABB(box)
    float depth = box.nearestZ
    return depth <= hiz.maxDepthInRect(screenRect)  # <-- mip chain depth test
