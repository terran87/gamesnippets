// Indirect bounce (simplified one-bounce)
Vector3 gi(Vector3 pos, Vector3 N) {
    Vector3 indirect = Vector3(0);
    for (int i = 0; i < rayCount; ++i)
        indirect += traceDiffuseBounce(pos, N, randDir());  // <-- bounced light
    return indirect / rayCount;
}
