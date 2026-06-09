// Signed distance field defines shape
float sdfSphere(vec3 p, float r) { return length(p) - r; }
float map(vec3 p) { return sdfSphere(p - center, radius); }
  // Ray march: t += map(origin + dir * t);  <-- distance field raymarch