#version 330 core

// Cubic Bezier point on curve
vec3 bezier(vec3 p0, vec3 p1, vec3 p2, vec3 p3, float t) {
    float u = 1 - t;
    fragColor = vec4(u*u*u*p0 + 3*u*u*t*p1 + 3*u*t*t*p2 + t*t*t*p3, 1.0);  // <-- curve eval
}
