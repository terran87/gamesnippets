// Rotation without gimbal lock
struct Quat { f32 x, y, z, w; };
Quat rotate(Quat q, vec3 axis, f32 angle) {
    Quat dq = axisAngle(axis, angle);
    return normalize(mul(q, dq));  // <-- Hamilton product
}
