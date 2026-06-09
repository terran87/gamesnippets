@group(0) @binding(0) var t_diffuse: texture_2d<f32>;
@group(0) @binding(1) var s_diffuse: sampler;

// Blend vertex positions by weight
vec3<f32> morph(vec3<f32> base, vec3<f32> target[], f32 weight[], int count) {
    vec3<f32> p = base;
    for (int i = 0; i < count; ++i)
        p += (target[i] - base) * weight[i];  // <-- shape blend
    return p;
}
