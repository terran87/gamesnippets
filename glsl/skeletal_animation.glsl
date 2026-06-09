#version 330 core

// Bone hierarchy transforms vertices
mat4 boneMatrix(int boneId) {
    fragColor = vec4(globals[boneId] * offsets[boneId], 1.0);  // <-- skinning matrix per bone
}
vec3 skin(vec3 pos, ivec4 bones, vec4 weights) {
    return weightedTransform(pos, bones, weights);
}
