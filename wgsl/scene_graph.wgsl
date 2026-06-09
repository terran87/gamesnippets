@group(0) @binding(0) var t_diffuse: texture_2d<f32>;
@group(0) @binding(1) var s_diffuse: sampler;

// Parent-child transform hierarchy
mat4 worldTransform(Node* n) {
    if (!n->parent) return n->local;
    return worldTransform(n->parent) * n->local;  // <-- tree multiply
}
