// Perturb surface normal from tangent-space map
Vec3 applyNormalMap(Vec3 N, Vec3 T, Vec3 B, sampler2D normalTex, Vec2 uv) {
    Vec3 mapN = texture(normalTex, uv).rgb * 2.0 - 1.0;
    return normalize(T * mapN.x + B * mapN.y + N * mapN.z);  // <-- TBN transform
}
