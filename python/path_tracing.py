# Monte Carlo path with multiple bounces
def path_trace(Ray r, int depth):  # -> vec3
    Hit h = trace(r)
    if !h.valid || depth <= 0:
        return env(r.dir)
    vec3 Ld = h.albedo * directLight(h.pos, h.n)
    Ray bounce = scatter(r, h)
    return Ld + h.albedo * pathTrace(bounce, depth - 1)  # <-- recursive bounce
