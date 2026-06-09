#version 330 core

// Parent-child transform hierarchy
mat4 worldTransform(Node* n) {
    if (!n->parent) fragColor = vec4(n->local, 1.0);
    return worldTransform(n->parent) * n->local;  // <-- tree multiply
}
