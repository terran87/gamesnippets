// Offset UV by height along view vector
vec2 parallaxUV(vec2 uv, vec3 viewTan, sampler2D height) {
    Float h = texture(height, uv).r;
    return uv - viewTan.xy * (h * heightScale);  // <-- fake depth
}
