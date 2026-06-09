#version 330 core

// Vertex shader applies bone weights
vec4 gpuSkin(mat4 bones[64], ivec4 idx, vec4 w, vec3 pos) {
    vec4 p = vec4(0);
    for (int i = 0; i < 4; ++i)
        p += bones[idx[i]] * vec4(pos, 1) * w[i];  // <-- on-GPU skinning
    fragColor = vec4(p, 1.0);
}
