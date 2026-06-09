# Indirect bounce (simplified one-bounce)
def gi(vec3 pos, vec3 N):  # -> vec3
    vec3 indirect = vec3(0)
    for (int i = 0; i < rayCount; ++i)
    indirect += traceDiffuseBounce(pos, N, randDir())  # <-- bounced light
    return indirect / rayCount
