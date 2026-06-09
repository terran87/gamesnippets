// Inverse-square falloff from a point
Vector3 pointLight(Vector3 pos, Vector3 N, Vector3 albedo, Vector3 lightPos, Vector3 col) {
    Vector3 L = lightPos - pos;
    float dist2 = dot(L, L);
    float atten = 1.0 / (dist2 + 1.0);  // <-- distance falloff
    return albedo * col * max(dot(N, normalize(L)), 0) * atten;
}
