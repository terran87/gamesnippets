// Offset UV by height along view vector
Vector2 parallaxUV(Vector2 uv, Vector3 viewTan, sampler2D height) {
    float h = texture(height, uv).r;
    return uv - viewTan.xy * (h * heightScale);  // <-- fake depth
}
