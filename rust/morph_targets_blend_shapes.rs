// Blend vertex positions by weight
Vec3 morph(Vec3 base, Vec3 target[], f32 weight[], i32 count) {
    Vec3 p = base;
    for (i32 i = 0; i < count; ++i)
        p += (target[i] - base) * weight[i];  // <-- shape blend
    return p;
}
