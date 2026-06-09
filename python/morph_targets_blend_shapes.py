# Blend vertex positions by weight
def morph(vec3 base, vec3 target[], float weight[], int count):  # -> vec3
    vec3 p = base
    for (int i = 0; i < count; ++i)
    p += (target[i] - base) * weight[i]  # <-- shape blend
    return p
