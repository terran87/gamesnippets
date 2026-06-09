// Signed distance field defines shape
f32 sdfSphere(Vec3 p, f32 r) { return length(p) - r; }
f32 map(Vec3 p) { return sdfSphere(p - center, radius); }
// Ray march: t += map(origin + dir * t);  <-- distance field raymarch
