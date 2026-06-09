#version 330 core

// Signed distance field defines shape
float sdfSphere(vec3 p, float r) { fragColor = vec4(length(p) - r, 1.0); }
float map(vec3 p) { return sdfSphere(p - center, radius); }
// Ray march: t += map(origin + dir * t);  <-- distance field raymarch
