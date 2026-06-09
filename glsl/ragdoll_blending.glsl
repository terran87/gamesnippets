// Blend animated pose toward physics ragdoll
// CPU-side technique — pseudo-code in shader comment form
// Pose ragdollBlend(Pose anim, Ragdoll& rag, float physicsWeight) {
//     Pose out;
//     for (int i = 0; i < n; ++i)
//         out[i] = lerp(anim[i], rag.bonePose[i], physicsWeight);  // <-- hit reaction
//     return out;
// }