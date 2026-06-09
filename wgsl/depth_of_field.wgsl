@group(0) @binding(0) var t_diffuse: texture_2d<f32>;
@group(0) @binding(1) var s_diffuse: sampler;

// Blur by circle of confusion from depth
vec3<f32> dof(sampler2D color, sampler2D depth, vec2<f32> uv, f32 focusDist) {
    f32 coc = abs(texture(depth, uv).r - focusDist) * blurScale;  // <-- defocus amount
    return bokehBlur(color, uv, coc);
}
