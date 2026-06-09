// Two-bone IK toward target
void twoBoneIK(Vector3 root, Vector3 mid, Vector3 end, Vector3 target) {
    float a = len(root, mid), b = len(mid, end);
    float c = clamp(len(root, target), abs(a-b)+eps, a+b-eps);
    float angle = acos((a*a + c*c - b*b) / (2*a*c));  // <-- reach target
    rotateBone(midJoint, angle);
}
