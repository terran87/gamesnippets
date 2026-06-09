// Blur by circle of confusion from depth
Vec3 dof(sampler2D color, sampler2D depth, Vec2 uv, f32 focusDist) {
    f32 coc = abs(texture(depth, uv).r - focusDist) * blurScale;  // <-- defocus amount
    return bokehBlur(color, uv, coc);
}
