#version 330 core

// Animation displacement drives character position
void applyRootMotion(Character& c, Pose& p) {
    vec3 delta = p.rootDelta;  // extracted from hip bone animation
    c.position += c.rotation * delta;  // <-- anim moves body
}
