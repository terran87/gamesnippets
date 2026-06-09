#include <metal_stdlib>
using namespace metal;

// Parent-child transform hierarchy
mat4 worldTransform(Node* n) {
    if (!n->parent) return n->local;
    return worldTransform(n->parent) * n->local;  // <-- tree multiply
}
