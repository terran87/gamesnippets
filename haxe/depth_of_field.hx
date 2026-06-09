// Blur by circle of confusion from depth
vec3 dof(sampler2D color, sampler2D depth, vec2 uv, Float focusDist) {
    Float coc = abs(texture(depth, uv).r - focusDist) * blurScale;  // <-- defocus amount
    return bokehBlur(color, uv, coc);
}
