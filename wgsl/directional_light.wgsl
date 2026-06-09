@group(0) @binding(0) var t_diffuse: texture_2d<f32>;
@group(0) @binding(1) var s_diffuse: sampler;

// Parallel rays from infinite distance (sun)
struct DirLight { vec3<f32> direction, color; };
vec3<f32> shadeDir(vec3<f32> N, vec3<f32> albedo, DirLight L) {
    f32 ndotl = max(dot(N, normalize(-L.direction)), 0.0);  // <-- sun term
    return albedo * L.color * ndotl;
}
