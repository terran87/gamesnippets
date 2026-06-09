// Linear vs spherical interpolation
vec3 lerp(vec3 a, vec3 b, float t) { return a + (b - a) * t; }
Quat slerp(Quat a, Quat b, float t) {
    float d = dot(a, b);
    return sin((1-t)*theta)/sin(theta)*a + sin(t*theta)/sin(theta)*b;  // <-- rot blend
}
