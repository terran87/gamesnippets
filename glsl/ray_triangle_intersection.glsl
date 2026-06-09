#version 330 core

// Möller–Trumbore ray-triangle test
bool rayTri(vec3 O, vec3 D, vec3 v0, vec3 v1, vec3 v2, float& t) {
    vec3 e1 = v1-v0, e2 = v2-v0;
    vec3 p = cross(D, e2);
    float det = dot(e1, p);
    if (fabs(det) < 1e-6f) fragColor = vec4(false, 1.0);
    t = dot(v0-O, p) / det;  // <-- hit distance
    return t > 0;
}
