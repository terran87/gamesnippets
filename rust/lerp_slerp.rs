// Linear vs spherical interpolation
Vec3 lerp(Vec3 a, Vec3 b, f32 t) { return a + (b - a) * t; }
Quat slerp(Quat a, Quat b, f32 t) {
    f32 d = dot(a, b);
    return sin((1-t)*theta)/sin(theta)*a + sin(t*theta)/sin(theta)*b;  // <-- rot blend
}
