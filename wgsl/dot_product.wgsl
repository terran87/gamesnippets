@group(0) @binding(0) var t_diffuse: texture_2d<f32>;
@group(0) @binding(1) var s_diffuse: sampler;

// Angle, projection, facing tests
f32 dot(vec3<f32> a, vec3<f32> b) { return a.x*b.x + a.y*b.y + a.z*b.z; }
bool facing(vec3<f32> forward, vec3<f32> toTarget) {
    return dot(normalize(forward), normalize(toTarget)) > 0.7f;  // <-- cosine similarity
}
