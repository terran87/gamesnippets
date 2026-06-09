// Animation displacement drives character position
void UapplyRootMotion::Run(Character& c, Pose& p) {
    vec3 delta = p.rootDelta;  // extracted from hip bone animation
    c.position += c.rotation * delta;  // <-- anim moves body
}
