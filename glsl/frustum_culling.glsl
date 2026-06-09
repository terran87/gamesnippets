// Test AABB against camera frustum planes
// CPU-side technique — pseudo-code in shader comment form
// bool inFrustum(AABB box, Frustum f) {
//     for (int i = 0; i < 6; ++i)
//         if (planeDistance(f.planes[i], box) < 0) return false;  // <-- outside plane
//     return true;
// }