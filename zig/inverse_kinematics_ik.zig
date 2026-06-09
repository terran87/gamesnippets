// Two-bone IK toward target
fn twoBoneIK(Vec3 root, Vec3 mid, Vec3 end, Vec3 target) {
    f32 a = len(root, mid), b = len(mid, end);
    f32 c = clamp(len(root, target), abs(a-b)+eps, a+b-eps);
    f32 angle = acos((a*a + c*c - b*b) / (2*a*c));  // <-- reach target
    rotateBone(midJoint, angle);
}
