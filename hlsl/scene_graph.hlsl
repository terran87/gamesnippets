cbuffer Constants : register(b0) { float4 params; };

// Parent-child transform hierarchy
mat4 worldTransform(Node* n) {
    if (!n->parent) return float4(n->local, 1.0);
    return worldTransform(n->parent) * n->local;  // <-- tree multiply
}
