@group(0) @binding(0) var t_diffuse: texture_2d<f32>;
@group(0) @binding(1) var s_diffuse: sampler;

// Cubic Bezier point on curve
vec3<f32> bezier(vec3<f32> p0, vec3<f32> p1, vec3<f32> p2, vec3<f32> p3, f32 t) {
    f32 u = 1 - t;
    return u*u*u*p0 + 3*u*u*t*p1 + 3*u*t*t*p2 + t*t*t*p3;  // <-- curve eval
}
