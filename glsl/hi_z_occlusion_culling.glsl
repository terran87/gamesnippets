// Compare bounding rect against hierarchical depth
// CPU-side technique — pseudo-code in shader comment form
// bool hiZVisible(AABB box, HiZBuffer& hiz) {
//     Rect screenRect = projectAABB(box);
//     float depth = box.nearestZ;
//     return depth <= hiz.maxDepthInRect(screenRect);  // <-- mip chain depth test
// }