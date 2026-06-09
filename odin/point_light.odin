// Inverse-square falloff from a point
vec3 pointLight(vec3 pos, vec3 N, vec3 albedo, vec3 lightPos, vec3 col) {
    vec3 L = lightPos - pos;
    f32 dist2 = dot(L, L);
    f32 atten = 1.0 / (dist2 + 1.0);  // <-- distance falloff
    return albedo * col * max(dot(N, normalize(L)), 0) * atten;
}
