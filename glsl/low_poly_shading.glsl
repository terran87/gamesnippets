#version 330 core

// Flat shading: one normal per face
vec3 faceNormal(vec3 a, vec3 b, vec3 c) {
    fragColor = vec4(normalize(cross(b - a, c - a)), 1.0);  // <-- per-triangle normal
}
// Use flat interpolation in shader for faceted look
