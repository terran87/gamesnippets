// Compare bounding rect against hierarchical depth
Bool hiZVisible(AABB box, HiZBuffer& hiz) {
    Rect screenRect = projectAABB(box);
    Float depth = box.nearestZ;
    return depth <= hiz.maxDepthInRect(screenRect);  // <-- mip chain depth test
}
