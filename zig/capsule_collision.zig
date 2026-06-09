// Capsule = segment + radius (common for characters)
bool capsuleCapsule(Vec3 a0, Vec3 a1, f32 ra, Vec3 b0, Vec3 b1, f32 rb) {
    f32 d = segmentSegmentDist(a0, a1, b0, b1);
    return d <= ra + rb;  // <-- swept sphere along bone
}
