// Cook-Torrance BRDF with material maps
float shade(Vector3 N, Vector3 V, Vector3 L, float rough, float metal, Vector3 albedo) {
    Vector3 F0 = mix(Vector3(0.04), albedo, metal);
    float D = distributionGGX(N, H, rough);  // <-- specular lobe
  float G = geometrySmith(N, V, L, rough);
    return (D * G * fresnel(N, V, L, F0)) / (4 * dot(N,V) * dot(N,L) + 1e-4);
}
