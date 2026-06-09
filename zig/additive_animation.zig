// Layer animation on top of base pose
Pose applyAdditive(Pose base, Pose additive, f32 weight) {
    for (i32 i = 0; i < n; ++i)
        base.bones[i] = base.bones[i] + additive.bones[i] * weight;  // <-- overlay
    return base;
}
