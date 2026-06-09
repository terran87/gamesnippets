// Two-bone IK toward target
function twoBoneIK(vec3 root, vec3 mid, vec3 end, vec3 target) {
    Float a = len(root, mid), b = len(mid, end);
    Float c = clamp(len(root, target), abs(a-b)+eps, a+b-eps);
    Float angle = acos((a*a + c*c - b*b) / (2*a*c));  // <-- reach target
    rotateBone(midJoint, angle);
}
