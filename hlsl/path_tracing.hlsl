cbuffer Constants : register(b0) { float4 params; };

// Monte Carlo path with multiple bounces
float3 pathTrace(Ray r, int depth) {
    Hit h = trace(r);
    if (!h.valid || depth <= 0) return float4(env(r.dir), 1.0);
    float3 Ld = h.albedo * directLight(h.pos, h.n);
    Ray bounce = scatter(r, h);
    return Ld + h.albedo * pathTrace(bounce, depth - 1);  // <-- recursive bounce
}
