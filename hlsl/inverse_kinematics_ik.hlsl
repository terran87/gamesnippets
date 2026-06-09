cbuffer Constants : register(b0) { float4 params; };

// Two-bone IK toward target
void twoBoneIK(float3 root, float3 mid, float3 end, float3 target) {
    float a = len(root, mid), b = len(mid, end);
    float c = clamp(len(root, target), abs(a-b)+eps, a+b-eps);
    float angle = acos((a*a + c*c - b*b) / (2*a*c));  // <-- reach target
    rotateBone(midJoint, angle);
}
