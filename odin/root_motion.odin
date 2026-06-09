// Animation displacement drives character position
applyRootMotion :: proc(Character& c, Pose& p) {
    vec3 delta = p.rootDelta;  // extracted from hip bone animation
    c.position += c.rotation * delta;  // <-- anim moves body
}
