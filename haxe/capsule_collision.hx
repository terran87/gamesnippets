// Capsule = segment + radius (common for characters)
Bool capsuleCapsule(Vec3 a0, Vec3 a1, Float ra, Vec3 b0, Vec3 b1, Float rb) {
    Float d = segmentSegmentDist(a0, a1, b0, b1);
    return d <= ra + rb;  // <-- swept sphere along bone
}
