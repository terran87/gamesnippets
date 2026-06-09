// Crossfade between two clips
Pose blend(Pose a, Pose b, f32 t) {
    Pose out;
    for (int i = 0; i < boneCount; ++i)
        out.bones[i] = lerp(a.bones[i], b.bones[i], t);  // <-- clip blend
    return out;
}
