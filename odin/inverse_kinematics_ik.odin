// Two-bone IK toward target
twoBoneIK :: proc(vec3 root, vec3 mid, vec3 end, vec3 target) {
    f32 a = len(root, mid), b = len(mid, end);
    f32 c = clamp(len(root, target), abs(a-b)+eps, a+b-eps);
    f32 angle = acos((a*a + c*c - b*b) / (2*a*c));  // <-- reach target
    rotateBone(midJoint, angle);
}
