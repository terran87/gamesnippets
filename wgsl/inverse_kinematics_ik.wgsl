@group(0) @binding(0) var t_diffuse: texture_2d<f32>;
@group(0) @binding(1) var s_diffuse: sampler;

// Two-bone IK toward target
void twoBoneIK(vec3<f32> root, vec3<f32> mid, vec3<f32> end, vec3<f32> target) {
    f32 a = len(root, mid), b = len(mid, end);
    f32 c = clamp(len(root, target), abs(a-b)+eps, a+b-eps);
    f32 angle = acos((a*a + c*c - b*b) / (2*a*c));  // <-- reach target
    rotateBone(midJoint, angle);
}
