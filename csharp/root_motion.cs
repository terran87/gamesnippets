// Animation displacement drives character position
void applyRootMotion(ref Character c, ref Pose p) {
    Vector3 delta = p.rootDelta;  // extracted from hip bone animation
    c.position += c.rotation * delta;  // <-- anim moves body
}
