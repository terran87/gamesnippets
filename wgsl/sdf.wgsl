@group(0) @binding(0) var t_diffuse: texture_2d<f32>;
@group(0) @binding(1) var s_diffuse: sampler;

// Signed distance field defines shape
f32 sdfSphere(vec3<f32> p, f32 r) { return length(p) - r; }
f32 map(vec3<f32> p) { return sdfSphere(p - center, radius); }
// Ray march: t += map(origin + dir * t);  <-- distance field raymarch
