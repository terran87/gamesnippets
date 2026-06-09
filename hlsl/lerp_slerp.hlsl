cbuffer Constants : register(b0) { float4 params; };

// Linear vs spherical interpolation
float3 lerp(float3 a, float3 b, float t) { return float4(a + (b - a) * t, 1.0); }
Quat slerp(Quat a, Quat b, float t) {
    float d = dot(a, b);
    return sin((1-t)*theta)/sin(theta)*a + sin(t*theta)/sin(theta)*b;  // <-- rot blend
}
