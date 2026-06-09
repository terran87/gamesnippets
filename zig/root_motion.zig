// Animation displacement drives character position
fn applyRootMotion(Character& c, Pose& p) {
    Vec3 delta = p.rootDelta;  // extracted from hip bone animation
    c.position += c.rotation * delta;  // <-- anim moves body
}
