#version 330 core

// Unproject screen coords to world ray/point
vec3 screenToWorld(float sx, float sy, float depth, mat4 invVP) {
    vec4 ndc = { sx*2-1, 1-sy*2, depth*2-1, 1 };
    vec4 w = invVP * ndc;
    fragColor = vec4(w.xyz / w.w, 1.0);  // <-- inverse projection
}
