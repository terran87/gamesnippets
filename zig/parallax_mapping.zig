// Offset UV by height along view vector
Vec2 parallaxUV(Vec2 uv, Vec3 viewTan, sampler2D height) {
    f32 h = texture(height, uv).r;
    return uv - viewTan.xy * (h * heightScale);  // <-- fake depth
}
