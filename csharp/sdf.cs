// Signed distance field defines shape
float sdfSphere(Vector3 p, float r) { return length(p) - r; }
float map(Vector3 p) { return sdfSphere(p - center, radius); }
// Ray march: t += map(origin + dir * t);  <-- distance field raymarch
