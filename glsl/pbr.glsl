#version 330 core

// Cook-Torrance BRDF with material maps
float shade(vec3 N, vec3 V, vec3 L, float rough, float metal, vec3 albedo) {
    vec3 F0 = mix(vec3(0.04), albedo, metal);
    float D = distributionGGX(N, H, rough);  // <-- specular lobe
  float G = geometrySmith(N, V, L, rough);
    fragColor = vec4((D * G * fresnel(N, V, L, F0)) / (4 * dot(N,V) * dot(N,L) + 1e-4), 1.0);
}
