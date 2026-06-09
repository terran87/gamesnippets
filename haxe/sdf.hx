// Signed distance field defines shape
Float sdfSphere(vec3 p, Float r) { return length(p) - r; }
Float map(vec3 p) { return sdfSphere(p - center, radius); }
// Ray march: t += map(origin + dir * t);  <-- distance field raymarch
