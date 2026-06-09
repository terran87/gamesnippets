// Perturb surface normal from tangent-space map
vec3 applyNormalMap(vec3 N, vec3 T, vec3 B, sampler2D normalTex, vec2 uv) {
    vec3 mapN = texture(normalTex, uv).rgb * 2.0 - 1.0;
    return normalize(T * mapN.x + B * mapN.y + N * mapN.z);  // <-- TBN transform
}
