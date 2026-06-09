cbuffer Constants : register(b0) { float4 params; };

// Animation displacement drives character position
void applyRootMotion(Character& c, Pose& p) {
    float3 delta = p.rootDelta;  // extracted from hip bone animation
    c.position += c.rotation * delta;  // <-- anim moves body
}
