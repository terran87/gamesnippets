// Parent-child transform hierarchy
Mat4 worldTransform(&mut Node n) {
    if (!n.parent) return n.local;
    return worldTransform(n.parent) * n.local;  // <-- tree multiply
}
