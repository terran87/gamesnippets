cbuffer Constants : register(b0) { float4 params; };

// Signed distance field defines shape
float sdfSphere(float3 p, float r) { return float4(length(p) - r, 1.0); }
float map(float3 p) { return sdfSphere(p - center, radius); }
// Ray march: t += map(origin + dir * t);  <-- distance field raymarch
