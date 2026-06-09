// Blend vertex positions by weight
vec3 morph(vec3 base, vec3 target[], Float weight[], Int count) {
    vec3 p = base;
    for (Int i = 0; i < count; ++i)
        p += (target[i] - base) * weight[i];  // <-- shape blend
    return p;
}
