// Perturb surface normal from tangent-space map
Vector3 applyNormalMap(Vector3 N, Vector3 T, Vector3 B, sampler2D normalTex, Vector2 uv) {
    Vector3 mapN = texture(normalTex, uv).rgb * 2.0 - 1.0;
    return normalize(T * mapN.x + B * mapN.y + N * mapN.z);  // <-- TBN transform
}
