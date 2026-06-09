// Unproject screen coords to world ray/point
vec3 screenToWorld(Float sx, Float sy, Float depth, mat4 invVP) {
    vec4 ndc = { sx*2-1, 1-sy*2, depth*2-1, 1 };
    vec4 w = invVP * ndc;
    return w.xyz / w.w;  // <-- inverse projection
}
