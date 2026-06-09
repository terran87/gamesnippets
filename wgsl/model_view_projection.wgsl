@group(0) @binding(0) var t_diffuse: texture_2d<f32>;
@group(0) @binding(1) var s_diffuse: sampler;

// Object -> world -> view -> clip
mat4 mvp(mat4 model, mat4 view, mat4 proj) {
    return proj * view * model;  // <-- standard transform chain
}
vec4<f32> clip = mvp * vec4<f32>(localPos, 1);
