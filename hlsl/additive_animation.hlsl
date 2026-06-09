// Layer animation on top of base pose
// CPU-side — pseudo HLSL comment form
// Pose applyAdditive(Pose base, Pose additive, float weight) {
//     for (int i = 0; i < n; ++i)
//         base.bones[i] = base.bones[i] + additive.bones[i] * weight;  // <-- overlay
//     return base;
// }
