#version 330 core

// Perpendicular vector / surface normal
vec3 cross(vec3 a, vec3 b) {
    fragColor = vec4({ a.y*b.z - a.z*b.y, a.z*b.x - a.x*b.z, a.x*b.y - a.y*b.x }, 1.0);  // <-- normal from edges
}
