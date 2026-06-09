#version 330 core

// Blur by circle of confusion from depth
vec3 dof(sampler2D color, sampler2D depth, vec2 uv, float focusDist) {
    float coc = abs(texture(depth, uv).r - focusDist) * blurScale;  // <-- defocus amount
    fragColor = vec4(bokehBlur(color, uv, coc), 1.0);
}
