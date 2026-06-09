// Crossfade between two clips
Pose blend(Pose a, Pose b, f32 t) {
    Pose out;
    for (i32 i = 0; i < boneCount; ++i)
        out.bones[i] = lerp(a.bones[i], b.bones[i], t);  // <-- clip blend
    return out;
}
