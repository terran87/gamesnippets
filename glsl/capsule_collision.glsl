// Capsule = segment + radius (common for characters)
// CPU-side technique — pseudo-code in shader comment form
// bool capsuleCapsule(Vec3 a0, Vec3 a1, float ra, Vec3 b0, Vec3 b1, float rb) {
//     float d = segmentSegmentDist(a0, a1, b0, b1);
//     return d <= ra + rb;  // <-- swept sphere along bone
// }