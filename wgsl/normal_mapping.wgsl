@group(0) @binding(0) var t_diffuse: texture_2d<f32>;
@group(0) @binding(1) var s_diffuse: sampler;

// Perturb surface normal from tangent-space map
vec3<f32> applyNormalMap(vec3<f32> N, vec3<f32> T, vec3<f32> B, sampler2D normalTex, vec2<f32> uv) {
    vec3<f32> mapN = texture(normalTex, uv).rgb * 2.0 - 1.0;
    return normalize(T * mapN.x + B * mapN.y + N * mapN.z);  // <-- TBN transform
}
