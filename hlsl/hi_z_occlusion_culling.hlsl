// Compare bounding rect against hierarchical depth
// CPU-side — pseudo HLSL comment form
// bool hiZVisible(AABB box, HiZBuffer& hiz) {
//     Rect screenRect = projectAABB(box);
//     float depth = box.nearestZ;
//     return depth <= hiz.maxDepthInRect(screenRect);  // <-- mip chain depth test
// }
