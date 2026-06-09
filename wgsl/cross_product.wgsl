@group(0) @binding(0) var t_diffuse: texture_2d<f32>;
@group(0) @binding(1) var s_diffuse: sampler;

// Perpendicular vector / surface normal
vec3<f32> cross(vec3<f32> a, vec3<f32> b) {
    return { a.y*b.z - a.z*b.y, a.z*b.x - a.x*b.z, a.x*b.y - a.y*b.x };  // <-- normal from edges
}
