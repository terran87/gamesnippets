// Cook-Torrance BRDF with material maps
Float shade(vec3 N, vec3 V, vec3 L, Float rough, Float metal, vec3 albedo) {
    vec3 F0 = mix(vec3(0.04), albedo, metal);
    Float D = distributionGGX(N, H, rough);  // <-- specular lobe
  Float G = geometrySmith(N, V, L, rough);
    return (D * G * fresnel(N, V, L, F0)) / (4 * dot(N,V) * dot(N,L) + 1e-4);
}
