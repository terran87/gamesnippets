# Crossfade between two clips
def blend(Pose a, Pose b, float t):  # -> Pose
    Pose out
    for (int i = 0; i < boneCount; ++i)
    out.bones[i] = lerp(a.bones[i], b.bones[i], t)  # <-- clip blend
    return out
