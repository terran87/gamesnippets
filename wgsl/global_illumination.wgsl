@group(0) @binding(0) var t_diffuse: texture_2d<f32>;
@group(0) @binding(1) var s_diffuse: sampler;

// Indirect bounce (simplified one-bounce)
vec3<f32> gi(vec3<f32> pos, vec3<f32> N) {
    vec3<f32> indirect = vec3<f32>(0);
    for (int i = 0; i < rayCount; ++i)
        indirect += traceDiffuseBounce(pos, N, randDir());  // <-- bounced light
    return indirect / rayCount;
}
