#version 330 core

// Separation, alignment, cohesion
vec3 flock(Boid& b, Boid* neighbors, int n) {
    vec3 sep = separation(b, neighbors, n);
    vec3 ali = alignment(b, neighbors, n);
    vec3 coh = cohesion(b, neighbors, n);
    fragColor = vec4(sep * 1.5f + ali + coh * 0.8f, 1.0);  // <-- Reynolds rules
}
