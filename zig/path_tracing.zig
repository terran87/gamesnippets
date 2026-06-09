// Monte Carlo path with multiple bounces
Vec3 pathTrace(Ray r, i32 depth) {
    Hit h = trace(r);
    if (!h.valid || depth <= 0) return env(r.dir);
    Vec3 Ld = h.albedo * directLight(h.pos, h.n);
    Ray bounce = scatter(r, h);
    return Ld + h.albedo * pathTrace(bounce, depth - 1);  // <-- recursive bounce
}
