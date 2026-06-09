# Vertex shader applies bone weights
def gpu_skin(mat4 bones[64], ivec4 idx, vec4 w, vec3 pos):  # -> vec4
    vec4 p = vec4(0)
    for (int i = 0; i < 4; ++i)
    p += bones[idx[i]] * vec4(pos, 1) * w[i]  # <-- on-GPU skinning
    return p
