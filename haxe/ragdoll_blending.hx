// Blend animated pose toward physics ragdoll
Pose ragdollBlend(Pose anim, Ragdoll& rag, Float physicsWeight) {
    Pose out;
    for (Int i = 0; i < n; ++i)
        out[i] = lerp(anim[i], rag.bonePose[i], physicsWeight);  // <-- hit reaction
    return out;
}
