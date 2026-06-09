# Layer animation on top of base pose
def apply_additive(Pose base, Pose additive, float weight):  # -> Pose
    for (int i = 0; i < n; ++i)
    base.bones[i] = base.bones[i] + additive.bones[i] * weight  # <-- overlay
    return base
