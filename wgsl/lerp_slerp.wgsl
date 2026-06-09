@group(0) @binding(0) var t_diffuse: texture_2d<f32>;
@group(0) @binding(1) var s_diffuse: sampler;

// Linear vs spherical interpolation
vec3<f32> lerp(vec3<f32> a, vec3<f32> b, f32 t) { return a + (b - a) * t; }
Quat slerp(Quat a, Quat b, f32 t) {
    f32 d = dot(a, b);
    return sin((1-t)*theta)/sin(theta)*a + sin(t*theta)/sin(theta)*b;  // <-- rot blend
}
