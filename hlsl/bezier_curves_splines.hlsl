cbuffer Constants : register(b0) { float4 params; };

// Cubic Bezier point on curve
float3 bezier(float3 p0, float3 p1, float3 p2, float3 p3, float t) {
    float u = 1 - t;
    return float4(u*u*u*p0 + 3*u*u*t*p1 + 3*u*t*t*p2 + t*t*t*p3, 1.0);  // <-- curve eval
}
