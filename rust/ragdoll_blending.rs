// Blend animated pose toward physics ragdoll
Pose ragdollBlend(Pose anim, &mut Ragdoll rag, f32 physicsWeight) {
    Pose out;
    for (i32 i = 0; i < n; ++i)
        out[i] = lerp(anim[i], rag.bonePose[i], physicsWeight);  // <-- hit reaction
    return out;
}
