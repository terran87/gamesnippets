#version 330 core

// Two-bone IK toward target
void twoBoneIK(vec3 root, vec3 mid, vec3 end, vec3 target) {
    float a = len(root, mid), b = len(mid, end);
    float c = clamp(len(root, target), abs(a-b)+eps, a+b-eps);
    float angle = acos((a*a + c*c - b*b) / (2*a*c));  // <-- reach target
    rotateBone(midJoint, angle);
}
