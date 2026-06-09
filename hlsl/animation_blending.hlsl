// Crossfade between two clips
// CPU-side — pseudo HLSL comment form
// Pose blend(Pose a, Pose b, float t) {
//     Pose out;
//     for (int i = 0; i < boneCount; ++i)
//         out.bones[i] = lerp(a.bones[i], b.bones[i], t);  // <-- clip blend
//     return out;
// }
