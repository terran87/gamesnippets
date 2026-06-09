// Cook-Torrance BRDF with material maps
f32 shade(Vec3 N, Vec3 V, Vec3 L, f32 rough, f32 metal, Vec3 albedo) {
    Vec3 F0 = mix(Vec3(0.04), albedo, metal);
    f32 D = distributionGGX(N, H, rough);  // <-- specular lobe
  f32 G = geometrySmith(N, V, L, rough);
    return (D * G * fresnel(N, V, L, F0)) / (4 * dot(N,V) * dot(N,L) + 1e-4);
}
