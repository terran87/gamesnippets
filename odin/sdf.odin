// Signed distance field defines shape
f32 sdfSphere(vec3 p, f32 r) { return length(p) - r; }
f32 map(vec3 p) { return sdfSphere(p - center, radius); }
// Ray march: t += map(origin + dir * t);  <-- distance field raymarch
