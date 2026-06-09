// Blend animated pose toward physics ragdoll
Pose ragdollBlend(Pose anim, ref Ragdoll rag, float physicsWeight) {
    Pose out;
    for (int i = 0; i < n; ++i)
        out[i] = lerp(anim[i], rag.bonePose[i], physicsWeight);  // <-- hit reaction
    return out;
}
