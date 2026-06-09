@group(0) @binding(0) var t_diffuse: texture_2d<f32>;
@group(0) @binding(1) var s_diffuse: sampler;

// Vertex shader applies bone weights
vec4<f32> gpuSkin(mat4 bones[64], ivec4 idx, vec4<f32> w, vec3<f32> pos) {
    vec4<f32> p = vec4<f32>(0);
    for (int i = 0; i < 4; ++i)
        p += bones[idx[i]] * vec4<f32>(pos, 1) * w[i];  // <-- on-GPU skinning
    return p;
}
