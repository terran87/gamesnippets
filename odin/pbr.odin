// Cook-Torrance BRDF with material maps
f32 shade(vec3 N, vec3 V, vec3 L, f32 rough, f32 metal, vec3 albedo) {
    vec3 F0 = mix(vec3(0.04), albedo, metal);
    f32 D = distributionGGX(N, H, rough);  // <-- specular lobe
  f32 G = geometrySmith(N, V, L, rough);
    return (D * G * fresnel(N, V, L, F0)) / (4 * dot(N,V) * dot(N,L) + 1e-4);
}
