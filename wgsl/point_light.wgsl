@group(0) @binding(0) var t_diffuse: texture_2d<f32>;
@group(0) @binding(1) var s_diffuse: sampler;

// Inverse-square falloff from a point
vec3<f32> pointLight(vec3<f32> pos, vec3<f32> N, vec3<f32> albedo, vec3<f32> lightPos, vec3<f32> col) {
    vec3<f32> L = lightPos - pos;
    f32 dist2 = dot(L, L);
    f32 atten = 1.0 / (dist2 + 1.0);  // <-- distance falloff
    return albedo * col * max(dot(N, normalize(L)), 0) * atten;
}
