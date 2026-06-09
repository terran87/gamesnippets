// Parent-child transform hierarchy
Matrix4x4 worldTransform(Node n) {
    if (!n.parent) return n.local;
    return worldTransform(n.parent) * n.local;  // <-- tree multiply
}
