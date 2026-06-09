@group(0) @binding(0) var t_diffuse: texture_2d<f32>;
@group(0) @binding(1) var s_diffuse: sampler;

// Bone hierarchy transforms vertices
mat4 boneMatrix(int boneId) {
    return globals[boneId] * offsets[boneId];  // <-- skinning matrix per bone
}
vec3<f32> skin(vec3<f32> pos, ivec4 bones, vec4<f32> weights) {
    return weightedTransform(pos, bones, weights);
}
