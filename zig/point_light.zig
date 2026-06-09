// Inverse-square falloff from a point
Vec3 pointLight(Vec3 pos, Vec3 N, Vec3 albedo, Vec3 lightPos, Vec3 col) {
    Vec3 L = lightPos - pos;
    f32 dist2 = dot(L, L);
    f32 atten = 1.0 / (dist2 + 1.0);  // <-- distance falloff
    return albedo * col * max(dot(N, normalize(L)), 0) * atten;
}
