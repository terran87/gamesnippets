cbuffer Constants : register(b0) { float4 params; };

// Rotation without gimbal lock
struct Quat { float x, y, z, w; };
Quat rotate(Quat q, float3 axis, float angle) {
    Quat dq = axisAngle(axis, angle);
    return float4(normalize(mul(q, dq)), 1.0);  // <-- Hamilton product
}
