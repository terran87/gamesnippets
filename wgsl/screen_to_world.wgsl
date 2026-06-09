@group(0) @binding(0) var t_diffuse: texture_2d<f32>;
@group(0) @binding(1) var s_diffuse: sampler;

// Unproject screen coords to world ray/point
vec3<f32> screenToWorld(f32 sx, f32 sy, f32 depth, mat4 invVP) {
    vec4<f32> ndc = { sx*2-1, 1-sy*2, depth*2-1, 1 };
    vec4<f32> w = invVP * ndc;
    return w.xyz / w.w;  // <-- inverse projection
}
