// Rotation without gimbal lock
struct Quat { float x, y, z, w; };
Quat rotate(Quat q, Vector3 axis, float angle) {
    Quat dq = axisAngle(axis, angle);
    return normalize(mul(q, dq));  // <-- Hamilton product
}
