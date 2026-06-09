// Rotation without gimbal lock
struct Quat { Float x, y, z, w; };
Quat rotate(Quat q, vec3 axis, Float angle) {
    Quat dq = axisAngle(axis, angle);
    return normalize(mul(q, dq));  // <-- Hamilton product
}
