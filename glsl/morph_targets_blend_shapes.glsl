#version 330 core

// Blend vertex positions by weight
vec3 morph(vec3 base, vec3 target[], float weight[], int count) {
    vec3 p = base;
    for (int i = 0; i < count; ++i)
        p += (target[i] - base) * weight[i];  // <-- shape blend
    fragColor = vec4(p, 1.0);
}
