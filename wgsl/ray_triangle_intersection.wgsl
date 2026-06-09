@group(0) @binding(0) var t_diffuse: texture_2d<f32>;
@group(0) @binding(1) var s_diffuse: sampler;

// Möller–Trumbore ray-triangle test
bool rayTri(vec3<f32> O, vec3<f32> D, vec3<f32> v0, vec3<f32> v1, vec3<f32> v2, f32& t) {
    vec3<f32> e1 = v1-v0, e2 = v2-v0;
    vec3<f32> p = cross(D, e2);
    f32 det = dot(e1, p);
    if (fabs(det) < 1e-6f) return false;
    t = dot(v0-O, p) / det;  // <-- hit distance
    return t > 0;
}
