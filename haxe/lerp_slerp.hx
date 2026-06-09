// Linear vs spherical interpolation
vec3 lerp(vec3 a, vec3 b, Float t) { return a + (b - a) * t; }
Quat slerp(Quat a, Quat b, Float t) {
    Float d = dot(a, b);
    return sin((1-t)*theta)/sin(theta)*a + sin(t*theta)/sin(theta)*b;  // <-- rot blend
}
