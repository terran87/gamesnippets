cbuffer Constants : register(b0) { float4 params; };

// Bone hierarchy transforms vertices
mat4 boneMatrix(int boneId) {
    return float4(globals[boneId] * offsets[boneId], 1.0);  // <-- skinning matrix per bone
}
float3 skin(float3 pos, ivec4 bones, float4 weights) {
    return weightedTransform(pos, bones, weights);
}
