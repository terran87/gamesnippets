// Bone hierarchy transforms vertices
Mat4 boneMatrix(i32 boneId) {
    return globals[boneId] * offsets[boneId];  // <-- skinning matrix per bone
}
Vec3 skin(Vec3 pos, ivec4 bones, Vec4 weights) {
    return weightedTransform(pos, bones, weights);
}
