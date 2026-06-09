@group(0) @binding(0) var t_diffuse: texture_2d<f32>;
@group(0) @binding(1) var s_diffuse: sampler;

// Separation, alignment, cohesion
vec3<f32> flock(Boid& b, Boid* neighbors, int n) {
    vec3<f32> sep = separation(b, neighbors, n);
    vec3<f32> ali = alignment(b, neighbors, n);
    vec3<f32> coh = cohesion(b, neighbors, n);
    return sep * 1.5f + ali + coh * 0.8f;  // <-- Reynolds rules
}
