// Linear vs spherical interpolation
Vector3 lerp(Vector3 a, Vector3 b, float t) { return a + (b - a) * t; }
Quat slerp(Quat a, Quat b, float t) {
    float d = dot(a, b);
    return sin((1-t)*theta)/sin(theta)*a + sin(t*theta)/sin(theta)*b;  // <-- rot blend
}
