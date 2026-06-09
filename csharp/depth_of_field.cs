// Blur by circle of confusion from depth
Vector3 dof(sampler2D color, sampler2D depth, Vector2 uv, float focusDist) {
    float coc = abs(texture(depth, uv).r - focusDist) * blurScale;  // <-- defocus amount
    return bokehBlur(color, uv, coc);
}
