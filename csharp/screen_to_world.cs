// Unproject screen coords to world ray/point
Vector3 screenToWorld(float sx, float sy, float depth, Matrix4x4 invVP) {
    Vector4 ndc = { sx*2-1, 1-sy*2, depth*2-1, 1 };
    Vector4 w = invVP * ndc;
    return w.xyz / w.w;  // <-- inverse projection
}
