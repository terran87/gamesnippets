#include <metal_stdlib>
using namespace metal;

// Bone hierarchy transforms vertices
mat4 boneMatrix(int boneId) {
    return globals[boneId] * offsets[boneId];  // <-- skinning matrix per bone
}
float3 skin(float3 pos, ivec4 bones, float4 weights) {
    return weightedTransform(pos, bones, weights);
}
