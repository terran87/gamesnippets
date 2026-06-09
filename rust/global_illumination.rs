// Indirect bounce (simplified one-bounce)
Vec3 gi(Vec3 pos, Vec3 N) {
    Vec3 indirect = Vec3(0);
    for (i32 i = 0; i < rayCount; ++i)
        indirect += traceDiffuseBounce(pos, N, randDir());  // <-- bounced light
    return indirect / rayCount;
}
