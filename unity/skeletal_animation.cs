// Bone hierarchy transforms vertices
mat4 boneMatrix(int boneId) {
    return globals[boneId] * offsets[boneId];  // <-- skinning matrix per bone
}
vec3 skin(vec3 pos, ivec4 bones, vec4 weights) {
    return weightedTransform(pos, bones, weights);
}
