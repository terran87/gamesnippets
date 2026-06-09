// Vertex shader applies bone weights
Vec4 gpuSkin(Mat4 bones[64], ivec4 idx, Vec4 w, Vec3 pos) {
    Vec4 p = Vec4(0);
    for (i32 i = 0; i < 4; ++i)
        p += bones[idx[i]] * Vec4(pos, 1) * w[i];  // <-- on-GPU skinning
    return p;
}
