@group(0) @binding(0) var t_diffuse: texture_2d<f32>;
@group(0) @binding(1) var s_diffuse: sampler;

// Flat shading: one normal per face
vec3<f32> faceNormal(vec3<f32> a, vec3<f32> b, vec3<f32> c) {
    return normalize(cross(b - a, c - a));  // <-- per-triangle normal
}
// Use flat interpolation in shader for faceted look
