// Bone hierarchy transforms vertices
Matrix4x4 boneMatrix(int boneId) {
    return globals[boneId] * offsets[boneId];  // <-- skinning matrix per bone
}
Vector3 skin(Vector3 pos, ivec4 bones, Vector4 weights) {
    return weightedTransform(pos, bones, weights);
}
