#include <metal_stdlib>
using namespace metal;

// Rotation without gimbal lock
struct Quat { float x, y, z, w; };
Quat rotate(Quat q, float3 axis, float angle) {
    Quat dq = axisAngle(axis, angle);
    return normalize(mul(q, dq));  // <-- Hamilton product
}
