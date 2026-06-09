// Vertex shader applies bone weights
Vector4 gpuSkin(Matrix4x4 bones[64], ivec4 idx, Vector4 w, Vector3 pos) {
    Vector4 p = Vector4(0);
    for (int i = 0; i < 4; ++i)
        p += bones[idx[i]] * Vector4(pos, 1) * w[i];  // <-- on-GPU skinning
    return p;
}
