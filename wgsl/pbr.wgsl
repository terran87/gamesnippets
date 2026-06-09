@group(0) @binding(0) var t_diffuse: texture_2d<f32>;
@group(0) @binding(1) var s_diffuse: sampler;

// Cook-Torrance BRDF with material maps
f32 shade(vec3<f32> N, vec3<f32> V, vec3<f32> L, f32 rough, f32 metal, vec3<f32> albedo) {
    vec3<f32> F0 = mix(vec3<f32>(0.04), albedo, metal);
    f32 D = distributionGGX(N, H, rough);  // <-- specular lobe
  f32 G = geometrySmith(N, V, L, rough);
    return (D * G * fresnel(N, V, L, F0)) / (4 * dot(N,V) * dot(N,L) + 1e-4);
}
