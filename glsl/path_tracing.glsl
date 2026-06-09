#version 330 core

// Monte Carlo path with multiple bounces
vec3 pathTrace(Ray r, int depth) {
    Hit h = trace(r);
    if (!h.valid || depth <= 0) fragColor = vec4(env(r.dir), 1.0);
    vec3 Ld = h.albedo * directLight(h.pos, h.n);
    Ray bounce = scatter(r, h);
    return Ld + h.albedo * pathTrace(bounce, depth - 1);  // <-- recursive bounce
}
