@group(0) @binding(0) var t_diffuse: texture_2d<f32>;
@group(0) @binding(1) var s_diffuse: sampler;

// Monte Carlo path with multiple bounces
vec3<f32> pathTrace(Ray r, int depth) {
    Hit h = trace(r);
    if (!h.valid || depth <= 0) return env(r.dir);
    vec3<f32> Ld = h.albedo * directLight(h.pos, h.n);
    Ray bounce = scatter(r, h);
    return Ld + h.albedo * pathTrace(bounce, depth - 1);  // <-- recursive bounce
}
