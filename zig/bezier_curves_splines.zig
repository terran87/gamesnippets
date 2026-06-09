// Cubic Bezier point on curve
Vec3 bezier(Vec3 p0, Vec3 p1, Vec3 p2, Vec3 p3, f32 t) {
    f32 u = 1 - t;
    return u*u*u*p0 + 3*u*u*t*p1 + 3*u*t*t*p2 + t*t*t*p3;  // <-- curve eval
}
