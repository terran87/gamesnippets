// Compare bounding rect against hierarchical depth
bool hiZVisible(AABB box, &mut HiZBuffer hiz) {
    Rect screenRect = projectAABB(box);
    f32 depth = box.nearestZ;
    return depth <= hiz.maxDepthInRect(screenRect);  // <-- mip chain depth test
}
