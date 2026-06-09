// Compare bounding rect against hierarchical depth
bool hiZVisible(AABB box, ref HiZBuffer hiz) {
    Rect screenRect = projectAABB(box);
    float depth = box.nearestZ;
    return depth <= hiz.maxDepthInRect(screenRect);  // <-- mip chain depth test
}
