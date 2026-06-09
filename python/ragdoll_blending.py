# Blend animated pose toward physics ragdoll
def ragdoll_blend(Pose anim, Ragdoll& rag, float physicsWeight):  # -> Pose
    Pose out
    for (int i = 0; i < n; ++i)
    out[i] = lerp(anim[i], rag.bonePose[i], physicsWeight)  # <-- hit reaction
    return out
