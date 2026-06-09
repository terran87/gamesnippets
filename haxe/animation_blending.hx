// Crossfade between two clips
Pose blend(Pose a, Pose b, Float t) {
    Pose out;
    for (Int i = 0; i < boneCount; ++i)
        out.bones[i] = lerp(a.bones[i], b.bones[i], t);  // <-- clip blend
    return out;
}
