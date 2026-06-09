// Unproject screen coords to world ray/point
Vec3 screenToWorld(f32 sx, f32 sy, f32 depth, Mat4 invVP) {
    Vec4 ndc = { sx*2-1, 1-sy*2, depth*2-1, 1 };
    Vec4 w = invVP * ndc;
    return w.xyz / w.w;  // <-- inverse projection
}
